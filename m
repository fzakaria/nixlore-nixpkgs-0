From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bazarr: harden systemd service
Date: Mon, 10 Aug 2026 08:07:39 +0000
Message-ID: <547944.r4893862831@nixpkgs.nixlore.dev>
In-Reply-To: <547944@nixpkgs.nixlore.dev>
References: <547944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547944#pullrequestreview-4893862831
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this, and apologies for the slow review. I built this and ran `nixosTests.bazarr` on my machine; everything passes.

I left a few inline comments. There were also a few more options I tested out that all passed on my machine. Curious to hear if they work for you as well.

- `MemoryDenyWriteExecute = true`: blocks W+X mappings
- `PrivateIPC = true`: private IPC namespace
- `PrivatePIDs = true`: private PID namespace
- `ProcSubset = "pid"`: hides non-process files in `/proc`
- ProtectSystem: read-only `/boot`, `/efi`, `/etc`, and `/usr`. Doesn't need `ReadWritePaths` like `"strict"`
- `SocketBindDeny = "any"` + `SocketBindAllow = "tcp:${toString cfg.listenPort}"`: refuse any binds except the one configured
- `SystemCallErrorNumber = "EPERM"`: filtered syscall returns an error Python can catch instead of just killing the process

Those (plus the inline comments) I worked the score down from your 1.5 to 1.1, and everything still seemed to be working correctly. It was also helpful for me personally to keep things straight by sorting alphabetically. Here's the combined block sorted:
```nix
{
  CapabilityBoundingSet = "";
  LockPersonality = true;
  MemoryDenyWriteExecute = true;
  NoNewPrivileges = true;
  PrivateDevices = true;
  PrivateIPC = true;
  PrivatePIDs = true;
  PrivateTmp = "disconnected";
  PrivateUsers = true;
  ProcSubset = "pid";
  ProtectClock = true;
  ProtectControlGroups = "strict";
  ProtectHome = true;
  ProtectHostname = true;
  ProtectKernelLogs = true;
  ProtectKernelModules = true;
  ProtectKernelTunables = true;
  ProtectProc = "invisible";
  ProtectSystem = "full";
  RemoveIPC = true;
  RestrictAddressFamilies = [
    "AF_INET"
    "AF_INET6"
    "AF_UNIX"
  ];
  RestrictNamespaces = true;
  RestrictRealtime = true;
  RestrictSUIDSGID = true;
  SocketBindAllow = "tcp:${toString cfg.listenPort}";
  SocketBindDeny = "any";
  SystemCallArchitectures = "native";
  SystemCallErrorNumber = "EPERM";
  SystemCallFilter = [
    "@system-service"
    "~@privileged"
    "~@resources"
  ];
}
```

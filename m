From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsidp: init at 0.0.4, nixos/tsidp: init module
Date: Sat, 27 Sep 2025 09:33:09 +0000
Message-ID: <446033.c3341446946@nixpkgs.nixlore.dev>
In-Reply-To: <446033@nixpkgs.nixlore.dev>
References: <446033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446033#issuecomment-3341446946
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try these hardening flags as well. You may need to conditionally grant access to tailscale socket if when use local tailscale is enabled
```
PrivateDevices = true;
ProtectControlGroups = true;
ProtectKernelModules = true;
ProtectSystem = "strict";
ProtectHostname = true;
ProtectProc = "invisible";
ProcSubset = "pid";
ProtectKernelLogs = true;
ProtectKernelTunables = true;
RuntimeDirectory = "tsidp";
ConfigurationDirectory = "tsidp";
StateDirectory = "tsidp";
RestrictAddressFamilies = [
          "AF_INET"
          "AF_INET6"
          "AF_UNIX"
];
RestrictRealtime = true;
SystemCallArchitectures = "native";
SystemCallFilter = [ "@system-service" ];
RestrictNamespaces = true;
LockPersonality = true;
RestrictSUIDSGID = true;
```

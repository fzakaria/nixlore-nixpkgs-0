From: "DoReVo" <DoReVo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager: 10-second delay for wifi after wake
Date: Wed, 08 Apr 2026 03:05:54 +0000
Message-ID: <476906.c4203518698@nixpkgs.nixlore.dev>
In-Reply-To: <476906@nixpkgs.nixlore.dev>
References: <476906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476906#issuecomment-4203518698
X-GitHub-Login: DoReVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same kill-and-respawn pattern as this issue, except at boot rather than after resume. Every boot here looks like:

```
Starting WPA Supplicant instance...
Started WPA Supplicant instance.
Starting Network Manager...
Started Network Manager.
Stopping WPA Supplicant instance...
wpa_supplicant.service: Deactivated successfully.
Starting WPA Supplicant instance...
Started WPA Supplicant instance.
```

NM kills wpa_supplicant about a second after taking ownership and re-spawns it. Most boots survive the cycle fine, but occasionally the wifi card ends up undetected by NM and the only way I've found to recover is to kick wpa_supplicant by hand. #479363 doesn't help because that fix only covers the resume path.

Adding `systemd.services.NetworkManager.after = [ "wpa_supplicant.service" ]` doesn't change anything — the kill happens after both units are fully up, so startup ordering is irrelevant.

What works here is dropping the auto-start and letting NM D-Bus-activate wpa_supplicant on demand:

```nix
systemd.services.wpa_supplicant.wantedBy = lib.mkForce [ ];
```

Boot logs after that:

```
Started Network Manager.
Starting WPA Supplicant instance...
Started WPA Supplicant instance.
Successfully initialized wpa_supplicant
```

Single start, NM as the only owner, no kill cycle. The activation file shipped by `pkgs.wpa_supplicant` already has `SystemdService=wpa_supplicant.service`, so dropping `WantedBy` seems harmless.

System: nixos-unstable, Intel Wi-Fi 6E AX211 (`iwlwifi`), NetworkManager 1.56.0, wpa_supplicant 2.11.

From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Tue, 27 Jan 2026 11:27:11 +0000
Message-ID: <480355.c3804623970@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3804623970
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least make it possible to disable it, as of now I am blocked from upgrading the OS until I find potentially many hours to debug this all the way.

As I said earlier, it's not simple to create a toggle because running wpa_supplicant as root again would require to recompile the package.
What we could do instead is to add some options to relax the hardening.

>  I am blocked from upgrading the OS until I find potentially many hours to debug this all the way.

Yeah, sorry about this. Try something like this to quickly remove some more restrictions:

```nix
services.systemd.wpa_supplicant = {
  AmbientCapabilities = [ "CAP_SYS_ADMIN" ];
  CapabilityBoundingSet = [ "CAP_SYS_ADMIN" ];
  PrivateDevices = lib.mkForce false;
  ProtectSystem = lib.mkForce false;
  ProtectHome = lib.mkForce false;
  ProtectKernelTunables = lib.mkForce false;
};
```

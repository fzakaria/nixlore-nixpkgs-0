From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/smartd: harden, add nixos tests
Date: Thu, 24 Sep 2026 17:57:10 +0000
Message-ID: <550343.rc4096776661@nixpkgs.nixlore.dev>
In-Reply-To: <550343.patch.3589e37706a0@nixpkgs.nixlore.dev>
References: <550343@nixpkgs.nixlore.dev> <550343.patch.3589e37706a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550343#discussion_r4096776661
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
> @@ -6,292 +6,366 @@
> [...]
> +
> +          StateDirectory = "smartd";
> +
> +          PrivateDevices = false;
> +          DevicePolicy = lib.mkIf (!cfg.autodetect) "closed";
> +          DeviceAllow = lib.mkIf (!cfg.autodetect) (lib.catAttrs "device" cfg.devices);
> +
> +          CapabilityBoundingSet = [

Based on the [source code](https://github.com/smartmontools/smartmontools/blob/06489e03695e0cf0a7366f0d402fbff8763bf3e6/src/smartd.cpp#L1247) of smartd I think there are some capabilities missing:
- `CAP_MKNOD`, which suggests that restricting devices using `DeviceAllow` and `DevicePolicy` might not be a good idea
- `CAP_SETGID`
- `CAP_SETUID`

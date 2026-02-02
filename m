From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: abort when encountering unknown xorg drivers
Date: Mon, 02 Feb 2026 19:16:45 +0000
Message-ID: <486149.c3837137299@nixpkgs.nixlore.dev>
In-Reply-To: <486149@nixpkgs.nixlore.dev>
References: <486149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486149#issuecomment-3837137299
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this with the following command:

```
NIXPKGS_ALLOW_UNFREE=1 nixos-rebuild build --override-input nixpkgs /path/to/my/nixpkgs/  --flake --impure
```

1. Adding `nvidia` to my `xserver.videoDrivers` (with `hardware.nvidia.open = true`) builds and the nvidia X11 module is aded to the X11 ModulePath in `result/etc/xorg.conf`
3. Same with `amdgpu`.
4. Adding `foobar` to my `xserver.videoDrivers` list triggers the assertion.

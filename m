From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-required-mounts: fix infinite recursion with userborn
Date: Thu, 12 Feb 2026 04:17:54 +0000
Message-ID: <488199.rc2796692713@nixpkgs.nixlore.dev>
In-Reply-To: <488199.patch.867b4878b711@nixpkgs.nixlore.dev>
References: <488199@nixpkgs.nixlore.dev> <488199.patch.867b4878b711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488199#discussion_r2796692713
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/eval-test.nix b/pkgs/by-name/ni/nix-required-mounts/eval-test.nix
> @@ -0,0 +1,42 @@
> [...]
> +in
> +
> +assert builtins.seq machine.config.system.build.toplevel true;
> +assert machine.config.programs.nix-required-mounts.allowedPatterns.nvidia-gpu.unsafeFollowSymlinks;
> +assert base.config.hardware.graphics.enable == true;
> +
> +runCommand "nix-required-mounts-eval-nvidia-gpu-preset" { } ''
> +  touch $out

Idk maybe something like

```suggestion
  echo "Successfully evaluated ${base.system.build.toplevel}
  echo "Successfully evaluated ${machine.system.build.toplevel}"
  echo "This means that combining nix-required-mounts with userborn no longer causes infinite recursion (#488199)"
```

From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-required-mounts: fix infinite recursion with userborn
Date: Thu, 12 Feb 2026 04:13:27 +0000
Message-ID: <488199.rc2796682446@nixpkgs.nixlore.dev>
In-Reply-To: <488199.patch.867b4878b711@nixpkgs.nixlore.dev>
References: <488199@nixpkgs.nixlore.dev> <488199.patch.867b4878b711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488199#discussion_r2796682446
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/eval-test.nix b/pkgs/by-name/ni/nix-required-mounts/eval-test.nix
> @@ -0,0 +1,42 @@
> [...]
> +  machine = base.extendModules {
> +    modules = [ { hardware.graphics.enable = true; } ];
> +  };
> +in
> +
> +assert builtins.seq machine.config.system.build.toplevel true;
> +assert machine.config.programs.nix-required-mounts.allowedPatterns.nvidia-gpu.unsafeFollowSymlinks;
> +assert base.config.hardware.graphics.enable == true;

`(x == true) === x` for `x: bool`

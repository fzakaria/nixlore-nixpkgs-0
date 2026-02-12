From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-required-mounts: fix infinite recursion with userborn
Date: Thu, 12 Feb 2026 04:20:31 +0000
Message-ID: <488199.rc2796699660@nixpkgs.nixlore.dev>
In-Reply-To: <488199.patch.867b4878b711@nixpkgs.nixlore.dev>
References: <488199@nixpkgs.nixlore.dev> <488199.patch.867b4878b711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488199#discussion_r2796699660
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/eval-test.nix b/pkgs/by-name/ni/nix-required-mounts/eval-test.nix
> @@ -0,0 +1,42 @@
> [...]
> +        enable = true;
> +        presets.nvidia-gpu.enable = true;
> +      };
> +      fileSystems."/".device = "/dev/null";
> +      boot.loader.grub.enable = false;
> +      system.stateVersion = lib.trivial.release;
> +    }
> +  );

```suggestion
    };
```

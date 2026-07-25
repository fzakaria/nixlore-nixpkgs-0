From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Sat, 25 Jul 2026 15:43:29 +0000
Message-ID: <515744.rc3650444474@nixpkgs.nixlore.dev>
In-Reply-To: <515744.patch.81fce9d2aafb@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.patch.81fce9d2aafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3650444474
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -0,0 +1,112 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.comfyui.extraArgs = [
> +      "--base-directory=/var/lib/comfyui"
> +      "--database-url=sqlite:///var/lib/comfyui/user/comfyui.db"

Missing a slash in the `sqlite:` scheme, needs to be 3 + the slash to start an absolute path.
```suggestion
      "--database-url=sqlite:////var/lib/comfyui/user/comfyui.db"
```

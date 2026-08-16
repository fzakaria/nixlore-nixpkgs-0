From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/comfyui: add dataDir option
Date: Sun, 16 Aug 2026 12:41:19 +0000
Message-ID: <553291.rc3791764129@nixpkgs.nixlore.dev>
In-Reply-To: <553291.patch.ae28c254da18@nixpkgs.nixlore.dev>
References: <553291@nixpkgs.nixlore.dev> <553291.patch.ae28c254da18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553291#discussion_r3791764129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -81,10 +108,14 @@ in
> [...]
>          RestartSec = "5sec"; # don't crash loop immediately
> -        StateDirectory = "comfyui";
> +        StateDirectory = lib.mkIf isDefaultDataDir "comfyui";
>          Type = "simple";
>          User = "comfyui";
>  
> +        # a bind mount, not ReadWritePaths: under ProtectHome a dataDir below /home would
> +        # otherwise land in the tmpfs and be lost on stop

```suggestion
        # This is a bind mount, not ReadWritePaths, so that with ProtectHome it is not shadowed by a tmpfs.
```

From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/comfyui: add dataDir option
Date: Sun, 16 Aug 2026 13:43:17 +0000
Message-ID: <553291.rc3791881452@nixpkgs.nixlore.dev>
In-Reply-To: <553291.rc3791759858@nixpkgs.nixlore.dev>
References: <553291@nixpkgs.nixlore.dev> <553291.rc3791759858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553291#discussion_r3791881452
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -46,19 +54,15 @@ in
> [...]
> +          so a flag repeated here wins.
>          '';
>        };
>      };
>    };
>  
>    config = lib.mkIf cfg.enable {
> -    services.comfyui.extraArgs = [

Note extraArgs is no longer just "extra" — the module's own flags live in it too. And a forced list drops --base-directory/--database-url while the tmpfiles rule and BindPaths= still point at dataDir, so forcing is fully on the user.

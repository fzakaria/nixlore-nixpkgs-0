From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: use env var instead of %d
Date: Mon, 13 Jul 2026 08:14:40 +0000
Message-ID: <540984.rc3569047685@nixpkgs.nixlore.dev>
In-Reply-To: <540984.patch.df590320f3f2@nixpkgs.nixlore.dev>
References: <540984@nixpkgs.nixlore.dev> <540984.patch.df590320f3f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540984#discussion_r3569047685
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -349,7 +351,7 @@ in
>      };
>  
>      extraConfigFiles = mkOption {
> -      type = types.listOf types.str;
> +      type = types.listOf types.path;

👎 

This allows path-literals as well and as soon as something in the code holds it wrong (i.e. `"${foo}"` instead of `toString foo`.

This is a massive footgun and really unexpected. My conclusion is pretty much, if it's about paths on a remote system (or paths pointing to secrets), Nix's path literals shouldn't be let anywhere near that and that includes not using types.path then.

Also, this is IMHO a special-case, usually it's a path outside the store, no?

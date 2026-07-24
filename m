From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVarsWith: Allow using pname + version
Date: Fri, 24 Jul 2026 07:42:11 +0000
Message-ID: <545009.rc3643747189@nixpkgs.nixlore.dev>
In-Reply-To: <545009.rc3642808921@nixpkgs.nixlore.dev>
References: <545009@nixpkgs.nixlore.dev> <545009.rc3642808921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545009#discussion_r3643747189
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-vars/replace-vars-with.nix b/pkgs/build-support/replace-vars/replace-vars-with.nix
> @@ -122,7 +122,11 @@ in
>  
>  stdenvNoCC.mkDerivation (
>    {
> -    name = baseNameOf src;
> +    name =
> +      if (builtins.hasAttr "pname" attrs && builtins.hasAttr "version" attrs) then

Thanks.
I didn't know that existed, I had found `builtins.hasAttr` from trying to rewrite my conditional, which I had written in a partially broken way as `builtins.intersectAttrs attrs { pname = null; version = null; } != { }` (that would be true if either `pname` or `version` is set.)

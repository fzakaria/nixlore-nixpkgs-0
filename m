From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVarsWith: Allow using pname + version
Date: Fri, 24 Jul 2026 03:54:03 +0000
Message-ID: <545009.rc3642808921@nixpkgs.nixlore.dev>
In-Reply-To: <545009.patch.ea676ee75644@nixpkgs.nixlore.dev>
References: <545009@nixpkgs.nixlore.dev> <545009.patch.ea676ee75644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545009#discussion_r3642808921
X-GitHub-Login: llakala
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

Nit - can we use `attrs ? pname && attrs ? version` instead? hasAttr is a just a worse version of the operator.

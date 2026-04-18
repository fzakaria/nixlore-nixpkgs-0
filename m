From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: reduce attrset merges in type constructors
Date: Sat, 18 Apr 2026 10:32:06 +0000
Message-ID: <510111.rc3105009619@nixpkgs.nixlore.dev>
In-Reply-To: <510111.patch.e138f7e01587@nixpkgs.nixlore.dev>
References: <510111@nixpkgs.nixlore.dev> <510111.patch.e138f7e01587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510111#discussion_r3105009619
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -997,8 +1009,10 @@ rec {
>          else
>            throw "The option `${showOption loc}` is defined as ${lib.strings.escapeNixIdentifier choice}, but ${lib.strings.escapeNixIdentifier choice} is not among the valid choices (${choicesStr}). Value ${choice} was defined in ${showFiles (getFiles defs)}.";
>        nestedTypes = tags;
> -      functor = defaultFunctor "attrTag" // {
> +      functor = {

I guess this is a tradeoff between performance and moving things into a shared interface.
People creating their own types look into lib.types how to do it, and them using defaultFunctor gives some kind of security that their functor is compliant with what we expect. 

Obviously inlining everything improves performance here, but weakens the interface.

From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: reduce attrset merges in type constructors
Date: Sun, 19 Apr 2026 04:10:21 +0000
Message-ID: <510111.rc3106259012@nixpkgs.nixlore.dev>
In-Reply-To: <510111.rc3105009619@nixpkgs.nixlore.dev>
References: <510111@nixpkgs.nixlore.dev> <510111.rc3105009619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510111#discussion_r3106259012
X-GitHub-Login: siraben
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

Yeah, this is going to be a bit of a tension re: performance and expressiveness. Since Nix is dynamic everything has a cost associated with it. Happy to pick it up again after your PR.

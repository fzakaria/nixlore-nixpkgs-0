From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.submoduleWith: prevent duplication from reimport
Date: Fri, 03 Apr 2026 15:49:32 +0000
Message-ID: <506165.rc3033363356@nixpkgs.nixlore.dev>
In-Reply-To: <506165.rc3032036636@nixpkgs.nixlore.dev>
References: <506165@nixpkgs.nixlore.dev> <506165.rc3032036636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506165#discussion_r3033363356
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1299,7 +1301,14 @@ rec {
> [...]
>            let
>              configuration = base.extendModules {
> -              modules = [ { _module.args.name = last loc; } ] ++ allModules defs;
> +              modules = [
> +                rec {
> +                  _file = ./types.nix;
> +                  key = "${_file}:set-name";
> +                  _module.args.name = last loc;

Like maybe, but this is a systematic issue.
To put it simply, we have not opened this can of worms. It's not "specced", documented or tested.
It's a change to the model how we think about imports and merging.
We have generally not taken import order into consideration in the context of other issues and features, so the interactions with the rest of the system has many unknowns.
Taking more steps in this directions will make users more susceptible to the module system's quirky import order behavior. (and making it less quirky risks a vast set of real NixOS configurations out there)

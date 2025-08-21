From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] various: move to by-name
Date: Thu, 21 Aug 2025 14:40:52 +0000
Message-ID: <435514.rc2291286791@nixpkgs.nixlore.dev>
In-Reply-To: <435514.rc2291068936@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev> <435514.rc2291068936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514#discussion_r2291286791
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epkowa/package.nix b/pkgs/by-name/ep/epkowa/package.nix
> @@ -474,7 +474,7 @@ in
>  let
>    fwdir = symlinkJoin {
>      name = "esci-firmware-dir";
> -    paths = lib.mapAttrsToList (name: value: value + /share/esci) plugins;
> +    paths = lib.mapAttrsToList (name: value: value + "/share/esci") plugins;

I agree that the error is leaking something about the way that `nixpkgs-vet` implements its checks. As you've surmised, this has to do with checking whether the by-name package pulls in content outside its package directory. The way the vet tool works is that it analyzes the AST without respect to the meaning, and bans all path expressions that aren't rooted in that package directory.

Wolfgang, you bring up whether a dynamic expression could be used to subvert this check. The `path` key in `pkgs` is such a way, yes, but it's quite a bit harder to do than it first appears. The vet tool also uses a shim to get information about the packages from Nix itself, along with the static information from the AST of `package.nix`.

All in all, the message led @jopejoe1 to make the correct transformation: the package always intended to create a list of strings with a certain suffix, and relied on Nix to convert a path literal to a string. It's better to just use a string.

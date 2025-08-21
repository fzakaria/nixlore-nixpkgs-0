From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] various: move to by-name
Date: Thu, 21 Aug 2025 14:53:43 +0000
Message-ID: <435514.rc2291325724@nixpkgs.nixlore.dev>
In-Reply-To: <435514.rc2291068936@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev> <435514.rc2291068936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514#discussion_r2291325724
X-GitHub-Login: wolfgangwalther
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

> the package always intended to create a list of strings with a certain suffix

That's where I disagree - the intent here is to pass a list of paths to `symlinkJoin`. I understand these to be store paths. A path to a subfolder for each derivation. And I think it's unfortunate that we have to resort to string concatenation for the same result here. No matter whether the suffix is given as path or string, the result will be a path anyway, because `value` is a path (right...?).

---

Anyway, this is certainly not a problem with this PR, just wanted to discuss whether there might be room for improvement for nixpkgs-vet here. Once the other thread is solved, this LGTM.

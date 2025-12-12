From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.dream-html: 3.11.1 -> 3.11.2
Date: Fri, 12 Dec 2025 16:48:28 +0000
Message-ID: <468160.rc2614918708@nixpkgs.nixlore.dev>
In-Reply-To: <468160.rc2594617020@nixpkgs.nixlore.dev>
References: <468160@nixpkgs.nixlore.dev> <468160.rc2594617020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468160#discussion_r2614918708
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dream-html/default.nix b/pkgs/development/ocaml-modules/dream-html/default.nix
> @@ -23,6 +23,5 @@ buildDunePackage {
>      description = "Write HTML directly in your OCaml source files with editor support";
>      license = lib.licenses.gpl3;
>      maintainers = [ lib.maintainers.naora ];
> -    broken = lib.versionAtLeast ppxlib.version "0.36";

> But now it is broken for ppxlib < 0.36. So please add a meta.broken attribute or a minimalOCamlVersion.

That would be easy enough to do, but why? There must be a huge number of packages here that are broken with older dependencies than are included in nixpkgs. Is the intention to mirror all the opam dependencies into `broken` rules? If that were the case, this `broken` flag would have to mention dune, ocaml, dream etc. Or are you envisioning some scenario where people mix and match older versions of nixpkgs with this updated derivation?

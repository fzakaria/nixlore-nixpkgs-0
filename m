From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.scenedetect: 0.6.6 -> 0.6.7.1
Date: Sat, 07 Feb 2026 18:59:18 +0000
Message-ID: <487394.rc2777935832@nixpkgs.nixlore.dev>
In-Reply-To: <487394.patch.f454b9f0fb32@nixpkgs.nixlore.dev>
References: <487394@nixpkgs.nixlore.dev> <487394.patch.f454b9f0fb32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487394#discussion_r2777935832
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scenedetect/default.nix b/pkgs/development/python-modules/scenedetect/default.nix
> @@ -22,16 +22,20 @@ let
>  in
>  buildPythonPackage rec {
>    pname = "scenedetect";
> -  version = "0.6.6";
> +  # note that nix-update will add "-release" (as in the github tag) at the end of the version, which will break the update
> +  # and versionCheckHook fails if version is including "-release"

That's the standard behavior, you can simply add `--vergion-regex "(.*)-release"` to the `nix-update` flags. No need to add a comment here.

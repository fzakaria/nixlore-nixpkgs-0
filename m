From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.camlp5:_8.03.2_=E2=86=92_8.04.00?=
Date: Thu, 23 Oct 2025 13:41:06 +0000
Message-ID: <454641.rc2455185267@nixpkgs.nixlore.dev>
In-Reply-To: <454641.rc2455097890@nixpkgs.nixlore.dev>
References: <454641@nixpkgs.nixlore.dev> <454641.rc2455097890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454641#discussion_r2455185267
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -2245,7 +2245,16 @@ let
>  
>          google-drive-ocamlfuse = callPackage ../applications/networking/google-drive-ocamlfuse { };
>  
> -        hol_light = callPackage ../applications/science/logic/hol_light { };
> +        hol_light = callPackage ../applications/science/logic/hol_light {
> +          camlp5 =
> +            if lib.versionAtLeast camlp5.version "8.04.00" then
> +              camlp5.overrideAttrs (_: {

Thanks for the hint. Done.

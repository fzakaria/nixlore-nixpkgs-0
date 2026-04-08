From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.lwt=5Feio:_0.5.1_=E2=86=92_0.6?=
Date: Wed, 08 Apr 2026 09:14:44 +0000
Message-ID: <507797.rc3050342737@nixpkgs.nixlore.dev>
In-Reply-To: <507797.patch.563249454d0a@nixpkgs.nixlore.dev>
References: <507797@nixpkgs.nixlore.dev> <507797.patch.563249454d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507797#discussion_r3050342737
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lwt_eio/default.nix b/pkgs/development/ocaml-modules/lwt_eio/default.nix
> @@ -2,35 +2,35 @@
> [...]
>    lwt,
>  }:
> -buildDunePackage rec {
> +
> +buildDunePackage (finalAttrs: {
>    pname = "lwt_eio";
> -  version = "0.5.1";
> +  version = if lib.versionAtLeast lwt.version "6.0.0" then "0.6" else "0.5.1";

quick question here, should we make `version` an argument above and inherit in `buildDunePackage` call like many other ocaml packages? (or it doesn't really matter)

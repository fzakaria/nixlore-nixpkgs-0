From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.logs:_0.8.0_=E2=86=92_0.9.0;_refa?= =?utf-8?q?ctor_to_buildTokpkg?=
Date: Tue, 05 Aug 2025 11:27:16 +0000
Message-ID: <430848.rc2254053214@nixpkgs.nixlore.dev>
In-Reply-To: <430848.rc2253920124@nixpkgs.nixlore.dev>
References: <430848@nixpkgs.nixlore.dev> <430848.rc2253920124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430848#discussion_r2254053214
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/logs/default.nix b/pkgs/development/ocaml-modules/logs/default.nix
> @@ -16,21 +16,17 @@
>    lwtSupport ? true,
>    cmdlinerSupport ? true,
>  }:
> -let
> -  pname = "logs";
> -  webpage = "https://erratique.ch/software/${pname}";
> -in

Disagree. Since most things are moving to `finalAttrs`, you definitely don’t want to use `pname` as the user can/will change it (CC: @SuperSandro2000). I believe there has also been a concerted effort to cut down on string interpolation / concatenation like this just to save 1 instance of duplication. It makes it easier to read/copy without the indirection for non-maintainers, & it’s less work for Nix.

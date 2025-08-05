From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.logs:_0.8.0_=E2=86=92_0.9.0;_refa?= =?utf-8?q?ctor_to_buildTokpkg?=
Date: Tue, 05 Aug 2025 11:54:33 +0000
Message-ID: <430848.rc2254119973@nixpkgs.nixlore.dev>
In-Reply-To: <430848.rc2253920124@nixpkgs.nixlore.dev>
References: <430848@nixpkgs.nixlore.dev> <430848.rc2253920124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430848#discussion_r2254119973
X-GitHub-Login: sternenseemann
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

The latest idea on the topic was to make things not depend on `finalAttrs` (https://github.com/NixOS/nixpkgs/pull/387725#issuecomment-2924073216) since the user *may* want to change it and it *may* be confusing what repercussions this may have. This `let` isn't affected by this reasoning as it is completely static, i.e. nothing changes by inlining it, except new duplication. It is also a very common pattern in `ocamlPackages`.

If you can show that changing this has a performance impact beyond the margin of error, I'm going to be impressed.

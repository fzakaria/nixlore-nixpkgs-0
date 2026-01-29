From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.cmdliner:_1.3.0_=E2=86=92_2.1.0?=
Date: Thu, 29 Jan 2026 06:14:00 +0000
Message-ID: <484655.rc2740123281@nixpkgs.nixlore.dev>
In-Reply-To: <484655.rc2737137807@nixpkgs.nixlore.dev>
References: <484655@nixpkgs.nixlore.dev> <484655.rc2737137807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484655#discussion_r2740123281
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/get-activity/default.nix b/pkgs/development/ocaml-modules/get-activity/default.nix
> @@ -37,5 +37,6 @@ buildDunePackage rec {
>      license = lib.licenses.mit;
>      changelog = "https://github.com/tarides/get-activity/releases/tag/${version}";
>      maintainers = with lib.maintainers; [ zazedd ];
> +    broken = true; # Not compatible with cmdliner ≥ 2.0

The OCaml compiler does not support linking two different versions of a single library. So this simple patch would not work. I think it is not worth the trouble fixing it now and instead just wait for upstream.

From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.ocaml-r:_0.6.0_=E2=86=92_0.7.0?=
Date: Wed, 10 Jun 2026 22:08:40 +0000
Message-ID: <530217.rc3391840404@nixpkgs.nixlore.dev>
In-Reply-To: <530217.patch.28c43f1cb366@nixpkgs.nixlore.dev>
References: <530217@nixpkgs.nixlore.dev> <530217.patch.28c43f1cb366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530217#discussion_r3391840404
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-r/default.nix b/pkgs/development/ocaml-modules/ocaml-r/default.nix
> @@ -12,24 +12,22 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "pveber";
> -    repo = "ocaml-r";
> -    rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-jPyVMxjeh9+xu0dD1gelAxcOhxouKczyvzVoKZ5oSrs=";
> +  src = fetchurl {
> +    url = "https://github.com/pveber/ocaml-r/releases/download/v${finalAttrs.version}/ocaml-r-${finalAttrs.version}.tbz";
> +    hash = "sha256-nbO36z/bSMb2vQjW5A9O2hjuF2RVzefFN53l/u3KF+o=";

Why fetchurl? Best to continue with `fetchFromGitHub` unless there's a reason.

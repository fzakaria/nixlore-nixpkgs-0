From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.repr:_0.7.0_=E2=86=92_0.8.0?=
Date: Wed, 26 Nov 2025 09:49:33 +0000
Message-ID: <465039.rc2564300468@nixpkgs.nixlore.dev>
In-Reply-To: <465039.rc2564290816@nixpkgs.nixlore.dev>
References: <465039@nixpkgs.nixlore.dev> <465039.rc2564290816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465039#discussion_r2564300468
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/repr/default.nix b/pkgs/development/ocaml-modules/repr/default.nix
> @@ -1,28 +1,31 @@
> [...]
> +  ocaml,
>    base64,
>    either,
>    fmt,
>    jsonm,
>    uutf,
>    optint,
> +  version ? if lib.versionAtLeast ocaml.version "5.3" then "0.8.0" else "0.7.0",

Yes. Instead of checking the version of OCaml, one could test the version of `ppxlib`.

From: "monke0192" <monke0192@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_build-fhsenv-bubblewrap:_fix_/usr/lib_to_point_?= =?utf-8?q?to_/usr/lib32_on_i686-=E2=80=A6?=
Date: Mon, 08 Dec 2025 20:00:38 +0000
Message-ID: <468536.rc2599953418@nixpkgs.nixlore.dev>
In-Reply-To: <468536.rc2596497082@nixpkgs.nixlore.dev>
References: <468536@nixpkgs.nixlore.dev> <468536.rc2596497082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468536#discussion_r2599953418
X-GitHub-Login: monke0192
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
> @@ -46,6 +46,13 @@ let
> [...]
>    isMultiBuild = multiArch && stdenv.system == "x86_64-linux";
> +  # What should lib be linked to: lib32 or lib64?
> +  defaultLib =
> +    {
> +      "i686-linux" = "lib32";
> +      "x86_64-linux" = "lib64";
> +    }
> +    .${stdenv.system} or (throw "Please expand list of system with defaultLib for '${stdenv.system}'");

Though, an `aarch64-linux` system also uses `lib` rather than `lib64`.

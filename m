From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_build-fhsenv-bubblewrap:_fix_/usr/lib_to_point_?= =?utf-8?q?to_/usr/lib32_on_i686-=E2=80=A6?=
Date: Mon, 08 Dec 2025 21:45:56 +0000
Message-ID: <468536.rc2600249868@nixpkgs.nixlore.dev>
In-Reply-To: <468536.rc2596497082@nixpkgs.nixlore.dev>
References: <468536@nixpkgs.nixlore.dev> <468536.rc2596497082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468536#discussion_r2600249868
X-GitHub-Login: trofi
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

> Wouldn't `lib` without 32 suffix be more correct on i686 though?

I would say yes, it should be just `lib`.

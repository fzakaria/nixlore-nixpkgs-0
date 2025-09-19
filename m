From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyopengl: 3.1.9 -> 3.1.10
Date: Fri, 19 Sep 2025 15:29:58 +0000
Message-ID: <444234.rc2363303198@nixpkgs.nixlore.dev>
In-Reply-To: <444234.patch.a99544ff7251@nixpkgs.nixlore.dev>
References: <444234@nixpkgs.nixlore.dev> <444234.patch.a99544ff7251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444234#discussion_r2363303198
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopengl/default.nix b/pkgs/development/python-modules/pyopengl/default.nix
> @@ -32,7 +32,7 @@ buildPythonPackage rec {
>        # so pyopengl can find them at runtime.
>        substituteInPlace OpenGL/platform/glx.py \
>          --replace-fail "'OpenGL'"  '"${pkgs.libGL}/lib/libOpenGL${ext}"' \
> -        --replace-fail '"GL",' '"${pkgs.libGL}/lib/libGL${ext}",' \
> +        --replace '"GL",' '"${pkgs.libGL}/lib/libGL${ext}",' \

If this fails, please investigate why. It may have slightly shifted

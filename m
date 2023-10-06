From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Fri, 06 Oct 2023 23:15:57 +0000
Message-ID: <254299.rc1349385020@nixpkgs.nixlore.dev>
In-Reply-To: <254299.rc1323166758@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.rc1323166758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1349385020
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obj2voxel/package.nix b/pkgs/by-name/ob/obj2voxel/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {
> +    description = "Convert OBJ and STL files to voxels, with support for textures";
> +    mainProgram = "obj2voxel";
> +    homepage = "https://github.com/Eisenwave/obj2voxel/blob/master/README.adoc";
> +    license = licenses.mit;
> +    platforms = platforms.all;

This seems remarkable, considering that the package does not use any libraries, CMake is known to be very portable, and pure standard C++ even more. So I would have expected that almost any platform can work (modulo maybe patching around some quirks). But since I have no non-unix platform to test here, I'll have to trust your assessment.

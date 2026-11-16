From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lz4: enable strictDeps, enable structuredAttrs, clean up
Date: Mon, 16 Nov 2026 14:44:34 +0000
Message-ID: <575660.rc4587180819@nixpkgs.nixlore.dev>
In-Reply-To: <575660.rc4568059237@nixpkgs.nixlore.dev>
References: <575660@nixpkgs.nixlore.dev> <575660.rc4568059237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575660#discussion_r4587180819
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lz/lz4/package.nix b/pkgs/by-name/lz/lz4/package.nix
> @@ -45,8 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
>    cmakeDir = "../build/cmake";
>    cmakeBuildDir = "build-dist";
>  
> -  doCheck = false; # tests take a very long time
> -  checkTarget = "test";
> +  # Tests take a very long time, and require CMake trickery
> +  # because they are implemented in a completely separate cmakeDir.
> +  doCheck = false;

The test suite has changed with https://github.com/NixOS/nixpkgs/pull/586959 , so I'd have to look into this again. The `CMakeLists.txt` in tests is now gone completely.

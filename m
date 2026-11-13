From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lz4: enable strictDeps, enable structuredAttrs, clean up
Date: Fri, 13 Nov 2026 20:07:05 +0000
Message-ID: <575660.rc4568059237@nixpkgs.nixlore.dev>
In-Reply-To: <575660.patch.f46b09526882@nixpkgs.nixlore.dev>
References: <575660@nixpkgs.nixlore.dev> <575660.patch.f46b09526882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575660#discussion_r4568059237
X-GitHub-Login: Sigmanificient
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

Myabe we could put them as `passthru.tests`?

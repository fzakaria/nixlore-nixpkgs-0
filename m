From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:52:00 +0000
Message-ID: <505237.rc4068538378@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.b26b6db1c1f2@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.b26b6db1c1f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068538378
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/og/ogre-next-2/package.nix b/pkgs/by-name/og/ogre-next-2/package.nix
> @@ -0,0 +1,214 @@
> [...]
> +    (lib.cmakeBool "OGRE_SIMD_NEON" false)
> +    (lib.cmakeBool "OGRE_SIMD_SSE2" false)
> +  ];
> +
> +  passthru.tests.pkg-config = testers.hasPkgConfigModules {
> +    package = finalAttrs.finalPackage;
> +    # On Linux OGRE_USE_NEW_PROJECT_NAME renames modules to OGRE-Next-*;
> +    # on macOS they retain the OGRE-* prefix.

This seems likely to be unintended behavior. Can you check with upstream?

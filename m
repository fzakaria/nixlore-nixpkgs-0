From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:43:40 +0000
Message-ID: <505237.rc4068507719@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.aa145dfd74e9@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.aa145dfd74e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068507719
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-physics/package.nix b/pkgs/by-name/gz/gz-physics/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    # Plugin shared libraries in the build tree need dartsim/bullet libs on the linker path.
> +    export ${ldLibraryPathEnv}=${
> +      lib.makeLibraryPath [
> +        dartsim
> +        bullet
> +        zlib
> +      ]
> +    }''${${ldLibraryPathEnv}:+:$${ldLibraryPathEnv}}

This is either missing `buildInputs` stuff, missing upstream linking flags, or (most likely), both. I would expect the resulting binaries to fail outside of `checkPhase` if they need the linker flags set to run.

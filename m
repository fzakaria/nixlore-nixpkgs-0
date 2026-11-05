From: "mosra" <mosra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Thu, 05 Nov 2026 21:22:51 +0000
Message-ID: <583190.rc4486231608@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.15095cc184f3@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.15095cc184f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4486231608
X-GitHub-Login: mosra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum/package.nix b/pkgs/by-name/ma/magnum/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +  withSDL2Application ? true,
> +  withStbImageImporter ? false,
> +  withWindowlessGlxApplication ? true,
> +  # keep-sorted end
> +
> +  # failing
> +  #  Starting Magnum::Vk::Test::ShaderTest with 12 test cases...
> +  # magnum> Utility::Path::read(): can't open ShaderTestFiles/vert-frag.spv: error 2 (No such file or directory)

The file is here: https://github.com/mosra/magnum/tree/master/src/Magnum/Vk/Test/ShaderTestFiles and CMake should propagate its location to the test file correctly, same as in any other tests that load files. Frankly not sure what could be different here :)

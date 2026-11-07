From: "mosra" <mosra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Sat, 07 Nov 2026 11:25:59 +0000
Message-ID: <583190.rc4501490072@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4486231608@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4486231608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4501490072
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

> Oh no, so actually unless `MAGNUM_BUILD_VK_TESTS=ON`, some tests such as `VkShaderTest` are run, but `VK_TEST_DIR` is not set.

Ah, damn, that was it. Too many combinations. Thanks for the patch, pushed as mosra/magnum@d2ef8a037791734eb06e63b1e2685e7cf1db3485.

The `XPASS` is for a test verifying that a `NoInit` constructor doesn't perform any initialization, and it's a bit brittle because it sometimes conflicts with GCC's optimizer (in this case with GCC 16, which the tests try to account for). I suppose no other tests fail in the same way for you, right? It's strange that just this one would be an exception. I made a rather random change in mosra/magnum@565eb20250c897d1d7284c45cdedb95491d426c6 but I have little hopes that it'll fix anything. What are the flags GCC uses when compiling the test? Maybe I could reproduce locally.

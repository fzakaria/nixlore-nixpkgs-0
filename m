From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Fri, 06 Nov 2026 13:44:50 +0000
Message-ID: <583190.rc4493046045@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4486231608@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4486231608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4493046045
X-GitHub-Login: arntanguy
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

Mmm no idea. The only thing I can think of is that it's pretty much the only test passing a single file

```cmake
corrade_add_test(VkShaderTest ShaderTest.cpp
    LIBRARIES MagnumVk
    FILES
        ShaderTestFiles/vert-frag.spv
)
```

So maybe something related to cmake's LIST handling?

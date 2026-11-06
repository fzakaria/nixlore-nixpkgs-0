From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Fri, 06 Nov 2026 15:24:01 +0000
Message-ID: <583190.rc4494092694@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4468795644@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4468795644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4494092694
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +  # Failing tests are :
> +  # - AssimpImporter -> probably due to ASSIMP 6 not being fully supported upstream
> +  # - Faad2AudioImporter -> decoding error
> +  postPatch = ''
> +    substituteInPlace src/MagnumPlugins/AssimpImporter/CMakeLists.txt \
> +      --replace "add_subdirectory(Test" "#add_subdirectory(Test"
> +    substituteInPlace src/MagnumPlugins/Faad2AudioImporter/CMakeLists.txt \
> +      --replace "add_subdirectory(Test" "#add_subdirectory(Test"

~~Actually I tried an it did not work, but maybe I misused it.~~ -> I misused it, it works.

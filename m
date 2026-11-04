From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Wed, 04 Nov 2026 14:29:34 +0000
Message-ID: <583190.rc4468795644@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.8f92a5b17173@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.8f92a5b17173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4468795644
X-GitHub-Login: nim65s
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

`substituteInPlace` can manage multiple files at once. 
But also ctestCheckHook :)

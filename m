From: "MunsMan" <MunsMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] martin: adding darwin support
Date: Wed, 02 Dec 2026 08:47:17 +0000
Message-ID: <594959.rc4766871616@nixpkgs.nixlore.dev>
In-Reply-To: <594959.rc4745759723@nixpkgs.nixlore.dev>
References: <594959@nixpkgs.nixlore.dev> <594959.rc4745759723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594959#discussion_r4766871616
X-GitHub-Login: MunsMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maplibre-native/package.nix b/pkgs/by-name/ma/maplibre-native/package.nix
> @@ -91,6 +91,10 @@ stdenv.mkDerivation {
>    postPatch = ''
>      rm -r vendor/{boost,expected-lite,freetype,glslang,harfbuzz,nunicode,protozero,rapidjson,sqlite,unordered_dense,Vulkan-Headers,VulkanMemoryAllocator}
>      rm vendor/{glslang,unordered_dense,vulkan}.cmake
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    substituteInPlace platform/darwin/darwin.cmake \
> +    --replace-fail "enable_language(OBJC OBJCXX Swift)" "enable_language(OBJC OBJCXX)"

To be honest, I didn't look further into maplibre-native. I'm interested in getting martin to run. 
From my quick look, there was not much Swift used and not for the rendering pipeline, which is why I tried this version.

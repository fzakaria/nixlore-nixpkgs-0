From: "Kasifrasi" <Kasifrasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Mon, 26 Oct 2026 00:42:56 +0000
Message-ID: <574874.rc4373145881@nixpkgs.nixlore.dev>
In-Reply-To: <574874.rc4322253284@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.rc4322253284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4373145881
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -94,36 +128,126 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +      vk_swiftshader_icd.json \
> +      chrome_100_percent.pak \
> +      chrome_200_percent.pak \
> +      resources.pak \
> +      icudtl.dat \
> +      v8_context_snapshot.bin
> +    do
> +      ln -s "$(readlink -f "$CEF_PATH/$file")" $out/lib/readest/

Agreed, I’ve replaced the file list with symlinks to everything in CEF’s Release and Resources directories and added a comment linking to CEF’s packaging documentation.

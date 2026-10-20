From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Tue, 20 Oct 2026 06:55:02 +0000
Message-ID: <574874.rc4322253284@nixpkgs.nixlore.dev>
In-Reply-To: <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4322253284
X-GitHub-Login: eljamm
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

Why not just link everything? this'd probably be more future-proof.

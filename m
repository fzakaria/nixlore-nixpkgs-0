From: "Kasifrasi" <Kasifrasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Mon, 26 Oct 2026 00:41:37 +0000
Message-ID: <574874.rc4373142156@nixpkgs.nixlore.dev>
In-Reply-To: <574874.rc4322241214@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.rc4322241214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4373142156
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -94,36 +128,126 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    $NM -D --undefined-only "$out/bin/readest" > readest-undefined-symbols.txt
> +
> +    if grep -Eq ' (webkit_|jsc_|JS[A-Z]|soup_)' readest-undefined-symbols.txt; then
> +      echo "readest references WebKitGTK/libsoup symbols; cannot drop the libraries" >&2
> +      exit 1
> +    fi
> +    patchelf --remove-needed libwebkit2gtk-4.1.so.0 --remove-needed libjavascriptcoregtk-4.1.so.0 \
> +      --remove-needed libsoup-3.0.so.0 $out/bin/readest

I’ve removed that block entirely. With the current CEF configuration, Readest no longer links against WebKitGTK, so the --remove-needed calls aren’t necessary anymore. Much of the initial packaging came from upstream’s Nix expression. I’ve since gone through it more carefully and cleaned up the parts we don’t need here.

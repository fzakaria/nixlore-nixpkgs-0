From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyspray: use cacert bundle instead of vendored CA bundle
Date: Sun, 25 Oct 2026 10:32:22 +0000
Message-ID: <578581.rc4370519164@nixpkgs.nixlore.dev>
In-Reply-To: <578581.rc4370154096@nixpkgs.nixlore.dev>
References: <578581@nixpkgs.nixlore.dev> <578581.rc4370154096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578581#discussion_r4370519164
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flyspray/package.nix b/pkgs/by-name/fl/flyspray/package.nix
> @@ -54,6 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
>      DIR="$out/share/php/flyspray"
>      mkdir -p "$DIR"
>      cp -Tr "$src" "$DIR"
> +
> +    chmod u+w "$DIR/vendor/guzzle/guzzle/src/Guzzle/Http/Resources"

Nix makes `$out` read-only when the builder exits, so I thought it not necessary. FYI Resources/ only holds that one file.

Quick example of the same pattern:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/bo/bookstack/package.nix#L28

Let me know if you'd like me to add it anyway :)

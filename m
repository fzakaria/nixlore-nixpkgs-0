From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upki: 1.0.3 -> 1.0.4
Date: Wed, 25 Nov 2026 18:42:45 +0000
Message-ID: <593220.rc4699336017@nixpkgs.nixlore.dev>
In-Reply-To: <593220.patch.58474fa5b8f9@nixpkgs.nixlore.dev>
References: <593220@nixpkgs.nixlore.dev> <593220.patch.58474fa5b8f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593220#discussion_r4699336017
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix
> @@ -61,10 +69,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        --target=${stdenv.hostPlatform.rust.rustcTarget}
>    '';
>  
> -  preCheck = ''
> -    # fetch_with_stale_local_manifest sets its local cache mtime to 1970-01-02.
> -    # Make the server fixture newer than that cache.
> -    touch -d @172800 upki-cli/tests/data/typical/revocation/manifest.json

FWIW this workaround gets dropped because the `manifest.json` is now generated on-the-fly: https://github.com/rustls/upki/pull/297/changes/4f8e5fcb8b8cc58adbbff18d751c74351e509389

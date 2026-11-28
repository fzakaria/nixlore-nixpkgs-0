From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keyguard: 2.3.4 -> 3.10.0
Date: Sat, 28 Nov 2026 08:54:26 +0000
Message-ID: <594072.rc4726283645@nixpkgs.nixlore.dev>
In-Reply-To: <594072.patch.2e6c93db5c66@nixpkgs.nixlore.dev>
References: <594072@nixpkgs.nixlore.dev> <594072.patch.2e6c93db5c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594072#discussion_r4726283645
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
> @@ -1,64 +1,139 @@
> [...]
> -    hash = "sha256-7n6/YgRzte2qsgQEfqppdpp5t8+xBjfOKjvNotAgJB0=";
> +    tag = "r20261127";
> +    hash = "sha256-08FlSRJv8ewDHOF0ZXGTlxBGpDhlo56UBPRPrOEcAmw=";
>    };
>  
> +  # the helpers are built by gradle, so their crates are vendored
> +  # (util/crypto has its own lockfile)
> +  rootCargoVendor = rustPlatform.fetchCargoVendor {

The update script fails because it doesn't update the fetchCargoVendor hashes. Tested by resetting to 3.9.0 and running it: version, tag and src hash update correctly, then mitmCache.updateScript fails with a hash mismatch on keyguard-cargo-deps-3.10.0-vendor-staging, so deps.json isn't regenerated.

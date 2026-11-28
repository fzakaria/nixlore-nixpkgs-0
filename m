From: "DarkGuibrine" <DarkGuibrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keyguard: 2.3.4 -> 3.10.0
Date: Sat, 28 Nov 2026 13:54:22 +0000
Message-ID: <594072.rc4727278769@nixpkgs.nixlore.dev>
In-Reply-To: <594072.rc4726283645@nixpkgs.nixlore.dev>
References: <594072@nixpkgs.nixlore.dev> <594072.rc4726283645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594072#discussion_r4727278769
X-GitHub-Login: DarkGuibrine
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

Fixed, update.sh now refreshes both hashes before regenerating deps.json. I tested by resetting to 3.9.0 and running update.sh; it updated correctly. Fix in commit 2e6c93db5.

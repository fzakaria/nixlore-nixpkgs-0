From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: 0.14.1 -> 0.15.4
Date: Thu, 22 Jan 2026 05:41:15 +0000
Message-ID: <482422.rc2715380683@nixpkgs.nixlore.dev>
In-Reply-To: <482422.rc2714466491@nixpkgs.nixlore.dev>
References: <482422@nixpkgs.nixlore.dev> <482422.rc2714466491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482422#discussion_r2715380683
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -169,6 +170,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      #   left: ElementEnd
>      #  right: Bytes([...])
>      "responses::tests::parse_responses"
> +    # thread 'store::search_tests' (912386) panicked at tests/src/store/mod.rs:116:10:
> +    # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent

> It'd be good to get this test running.

ideally, yes. Then would be able to re-introduce these tests as well:

https://github.com/debtquity/nixpkgs/blob/1455b99d1bce6e40b65d2d248c64852ddece458e/pkgs/by-name/st/stalwart-mail/package.nix#L135-L140

Shouldn't be too difficult to setup an ephemeral rocksdb for cargo test phase.

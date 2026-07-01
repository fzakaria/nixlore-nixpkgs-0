From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchCargoVendor: make crates.io URL configurable
Date: Wed, 01 Jul 2026 16:55:58 +0000
Message-ID: <537057.rc3507733280@nixpkgs.nixlore.dev>
In-Reply-To: <537057.rc3501973181@nixpkgs.nixlore.dev>
References: <537057@nixpkgs.nixlore.dev> <537057.rc3501973181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537057#discussion_r3507733280
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
> @@ -106,6 +111,9 @@ let
>        outputHashAlgo = if hash == "" then "sha256" else null;
>        outputHashMode = "recursive";
>      }
> +    // lib.optionalAttrs (cratesMirrorUrl != null) {
> +      env.CARGO_VENDOR_CRATES_MIRROR_URL = cratesMirrorUrl;
> +    }

Good catch. I've made a change to address that, let me know your thoughts

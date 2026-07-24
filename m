From: "Tenshock" <Tenshock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtk: fix build with Rust 1.97
Date: Fri, 24 Jul 2026 16:55:43 +0000
Message-ID: <545266.rc3646897752@nixpkgs.nixlore.dev>
In-Reply-To: <545266.rc3646699640@nixpkgs.nixlore.dev>
References: <545266@nixpkgs.nixlore.dev> <545266.rc3646699640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545266#discussion_r3646897752
X-GitHub-Login: Tenshock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtk/package.nix b/pkgs/by-name/rt/rtk/package.nix
> @@ -24,6 +24,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-XKUKdhxfnwUCOx9slqx4oUFa09HcosPLVh5Xkh87oSk=";
>  
> +  # Rust 1.97's dead_code_pub_in_binary analysis exposes dead code in test builds.
> +  # Fixed upstream on develop after 0.43.0:
> +  # https://github.com/rtk-ai/rtk/commit/73b8cb3069297374a3de58552b9fe4aa2cda3a41

Cherry-picking the introduced changes by this commit would add enormous content, as you can see by checking the [very commit](https://github.com/rtk-ai/rtk/commit/73b8cb3069297374a3de58552b9fe4aa2cda3a41).

The fix was indeed to use the `FILTERS_TOML` constant. I think the safest patch is to silent the rust compiler warning while waiting for a new rtk release.

I hope I understood clearly what you meant

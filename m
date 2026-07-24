From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtk: fix build with Rust 1.97
Date: Fri, 24 Jul 2026 16:16:39 +0000
Message-ID: <545266.rc3646699640@nixpkgs.nixlore.dev>
In-Reply-To: <545266.patch.2f08d9917d9a@nixpkgs.nixlore.dev>
References: <545266@nixpkgs.nixlore.dev> <545266.patch.2f08d9917d9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545266#discussion_r3646699640
X-GitHub-Login: JohnRTitor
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

Can we cherry pick the patch here?

From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: 3.94 -> 3.97
Date: Mon, 29 Sep 2025 12:10:21 +0000
Message-ID: <447064.rc2387712732@nixpkgs.nixlore.dev>
In-Reply-To: <447064.patch.d1b6f8042ac4@nixpkgs.nixlore.dev>
References: <447064@nixpkgs.nixlore.dev> <447064.patch.d1b6f8042ac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447064#discussion_r2387712732
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seaweedfs/package.nix b/pkgs/by-name/se/seaweedfs/package.nix
> @@ -39,28 +39,34 @@ buildGoModule rec {
> [...]
> +    # Remove unmaintained tests and those that require additional services.
> +    + ''
> +      rm -rf unmaintained test/s3 test/fuse_integration test/erasure_coding test/kms
> +    ''
> +    # TestECEncodingVolumeLocationTimingBug, TestECEncodingMasterTimingRaceCondition: weed binary not found
> +    + ''
> +      export PATH=$PATH:$NIX_BUILD_TOP/go/bin
> +    '';

There's no need to overcomplicate this with string concatenation. Comments can be inline.

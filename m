From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iroh: Split into multiple packages
Date: Wed, 22 Oct 2025 15:57:53 +0000
Message-ID: <454240.rc2452584934@nixpkgs.nixlore.dev>
In-Reply-To: <454240.rc2452327705@nixpkgs.nixlore.dev>
References: <454240@nixpkgs.nixlore.dev> <454240.rc2452327705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454240#discussion_r2452584934
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/iroh/irohPackage.nix b/pkgs/tools/networking/iroh/irohPackage.nix
> @@ -20,14 +25,27 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      );
> +
> +      binaryFlag = lib.optionals (!isNull targetBinary) ("--bin ${targetBinary}");
> +    in
> +    [
> +      featureFlag
> +      binaryFlag
> +    ];

Much less readable IMO

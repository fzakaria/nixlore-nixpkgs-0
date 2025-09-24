From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: make availability warnings into errors
Date: Wed, 24 Sep 2025 20:52:52 +0000
Message-ID: <445119.rc2377053913@nixpkgs.nixlore.dev>
In-Reply-To: <445119.rc2377016495@nixpkgs.nixlore.dev>
References: <445119@nixpkgs.nixlore.dev> <445119.rc2377016495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445119#discussion_r2377053913
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moltenvk/package.nix b/pkgs/by-name/mo/moltenvk/package.nix
> @@ -103,6 +110,9 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optional enablePrivateAPIUsage "-DMVK_USE_METAL_PRIVATE_API=1"
>    );
>  
> +  # MoltenVK does its own checks for availability by probing the version at runtime and checking the MSL version.
> +  allowUnguardedAvailability = true;

Sure, feel free to test a bootstrap with the proposed changes. The documentation will also need updating.

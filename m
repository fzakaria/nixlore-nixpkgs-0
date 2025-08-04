From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: disable auto-update
Date: Mon, 04 Aug 2025 20:52:10 +0000
Message-ID: <431022.rc2252560219@nixpkgs.nixlore.dev>
In-Reply-To: <431022.rc2252557077@nixpkgs.nixlore.dev>
References: <431022@nixpkgs.nixlore.dev> <431022.rc2252557077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431022#discussion_r2252560219
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
> @@ -81,6 +81,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
>        nixos-test-driver-busybox = nixosTests.nixos-test-driver.busybox;
>      };
> +    # Updating ruff needs to be done on staging. Disabling r-ryantm update bot:

Oh right. I wasn't sure that merging into `staging-next` "in general" was a thing. Fixed the comment.

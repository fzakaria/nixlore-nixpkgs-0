From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: disable asan test for auparse
Date: Wed, 08 Oct 2025 09:49:37 +0000
Message-ID: <449606.rc2413265490@nixpkgs.nixlore.dev>
In-Reply-To: <449606.patch.e6ce9a4fca23@nixpkgs.nixlore.dev>
References: <449606@nixpkgs.nixlore.dev> <449606.patch.e6ce9a4fca23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449606#discussion_r2413265490
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
> @@ -36,6 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-NX0TWA+LtcZgbM9aQfokWv2rGNAAb3ksGqAH8URAkYM=";
>    };
>  
> +  patches = [

We shouldn't introduce a patch just so a test can run on a specific kernel. 

Instead, I propose we add the test to passthru [like I did for openssh](https://github.com/NixOS/nixpkgs/pull/277579) not building them by default when you build the package. I don't have a strong opinion whether we include this in a release.nix or whether it's enough to have it in `passthru` so that contributors can test it easily and ofborg tests it automatically.

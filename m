From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl_2_4_6: skip `elf-sans-immobile.test.sh` to avoid ZFS hang
Date: Sat, 01 Aug 2026 09:01:16 +0000
Message-ID: <548013.rc3695296211@nixpkgs.nixlore.dev>
In-Reply-To: <548013.patch.737e9afb7091@nixpkgs.nixlore.dev>
References: <548013@nixpkgs.nixlore.dev> <548013.patch.737e9afb7091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548013#discussion_r3695296211
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
> @@ -186,6 +186,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # https://github.com/openzfs/zfs/issues/18135#issuecomment-5141375047
> +    # To unbreak Hydra, skip the test.
> +    if lib.versionOlder finalAttrs.version "2.5.0" then
> +      ''
> +        rm tests/elf-sans-immobile.test.sh
> +      ''
> +    else
> +      null;

I did this rather than `lib.optionalString` to avoid changing the other SBCL derivations. Happy to change this if folks prefer.

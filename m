From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: fix PKCS#11 tests instead of disabling softhsm
Date: Fri, 24 Oct 2025 09:23:31 +0000
Message-ID: <454782.rc2459482511@nixpkgs.nixlore.dev>
In-Reply-To: <454782.patch.5c98215bcdf9@nixpkgs.nixlore.dev>
References: <454782@nixpkgs.nixlore.dev> <454782.patch.5c98215bcdf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454782#discussion_r2459482511
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -65,6 +65,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
>      ./dont_create_privsep_path.patch
> +
> +    # See discussion in https://github.com/NixOS/nixpkgs/issues/453782 and
> +    # https://github.com/openssh/openssh-portable/pull/602
> +    ./fix_pkcs11_tests.patch

Couldn't we `fetchpatch2` that instead from githubusercontent.com?

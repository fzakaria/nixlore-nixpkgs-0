From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-vipaccess: fix build
Date: Sat, 11 Oct 2025 22:07:11 +0000
Message-ID: <448410.rc2423162143@nixpkgs.nixlore.dev>
In-Reply-To: <448410.patch.804a13966f71@nixpkgs.nixlore.dev>
References: <448410@nixpkgs.nixlore.dev> <448410.patch.804a13966f71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448410#discussion_r2423162143
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-vipaccess/default.nix b/pkgs/development/python-modules/python-vipaccess/default.nix
> @@ -24,15 +24,23 @@ buildPythonPackage rec {
> [...]
> -    pytest tests/ -k 'not test_check_token'
> +    substituteInPlace tests/test_utils.py \
> +      --replace-fail "test_check_TOTP_token_models" "check_TOTP_token_models" \
> +      --replace-fail "test_check_HOTP_token_models" "check_HOTP_token_models"
>    '';
>  
> +  disabledTests = [
> +    "test_check_token_detects_invalid_token"

Please include the reason for skipping this test.

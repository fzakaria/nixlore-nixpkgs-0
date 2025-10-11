From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-vipaccess: fix build
Date: Sat, 11 Oct 2025 22:07:25 +0000
Message-ID: <448410.rc2423162277@nixpkgs.nixlore.dev>
In-Reply-To: <448410.patch.804a13966f71@nixpkgs.nixlore.dev>
References: <448410@nixpkgs.nixlore.dev> <448410.patch.804a13966f71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448410#discussion_r2423162277
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-vipaccess/default.nix b/pkgs/development/python-modules/python-vipaccess/default.nix
> @@ -24,15 +24,23 @@ buildPythonPackage rec {
> [...]
> +      --replace-fail "test_check_HOTP_token_models" "check_HOTP_token_models"
>    '';
>  
> +  disabledTests = [
> +    "test_check_token_detects_invalid_token"
> +  ];
> +
>    meta = with lib; {

```suggestion
  meta = {
```
(why not, if you are willing to).

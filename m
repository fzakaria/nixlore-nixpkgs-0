From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.proton-client: drop
Date: Sat, 29 Nov 2025 15:24:53 +0000
Message-ID: <462851.rc2573061302@nixpkgs.nixlore.dev>
In-Reply-To: <462851.patch.165fda1fa6d3@nixpkgs.nixlore.dev>
References: <462851@nixpkgs.nixlore.dev> <462851.patch.165fda1fa6d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462851#discussion_r2573061302
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-client/default.nix b/pkgs/development/python-modules/proton-client/default.nix
> @@ -46,17 +46,25 @@ buildPythonPackage rec {
>    nativeCheckInputs = [ pytestCheckHook ];
>  
>    disabledTests = [
> -    #ValueError: Invalid modulus
> +    # ValueError: Invalid modulus
>      "test_modulus_verification"
> +
> +    # ValueError: password cannot be longer than 72 bytes

I think this already indicates a serious compatibility issue?

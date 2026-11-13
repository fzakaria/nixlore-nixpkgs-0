From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Fri, 13 Nov 2026 15:38:21 +0000
Message-ID: <586824.rc4565362721@nixpkgs.nixlore.dev>
In-Reply-To: <586824@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4565362721
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imagecodecs/default.nix b/pkgs/development/python-modules/imagecodecs/default.nix
> @@ -78,7 +78,8 @@ buildPythonPackage rec {
>    prePatch = ''
>      substituteInPlace setup.py \
>        --replace-fail "/usr/include/openjpeg" "${openjpeg.dev}/include/openjpeg" \
> -      --replace-fail "/usr/include/jxrlib" "${jxrlib}/include/jxrlib"
> +      --replace-fail "/usr/include/jxrlib" "${jxrlib}/include/jxrlib" \
> +      --replace-fail "'bmp'," "'bmp', 'ccitt',"

As I understand it, the CCITT codec is enabled by default in the latest version (v2026.11.11), which was merged into the staging branch in PR #582105

https://github.com/cgohlke/imagecodecs/blob/172833cbf52874debd1d0a112360459e09e820b7/setup.py#L331

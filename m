From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flatlatex: fix build/test on python 3.14
Date: Fri, 04 Dec 2026 20:54:48 +0000
Message-ID: <597602.rc4805846404@nixpkgs.nixlore.dev>
In-Reply-To: <597602.patch.831ce8fefbbb@nixpkgs.nixlore.dev>
References: <597602@nixpkgs.nixlore.dev> <597602.patch.831ce8fefbbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597602#discussion_r4805846404
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flatlatex/default.nix b/pkgs/development/python-modules/flatlatex/default.nix
> @@ -18,7 +18,13 @@ buildPythonPackage rec {
>      hash = "sha256-UXDhvNT8y1K9vf8wCxS2hzBIO8RvaiqJ964rsCTk0Tk=";
>    };
>  
> -  disabled = pythonAtLeast "3.14";
> +  patches = [
> +    # Python 3.14 support: https://github.com/jb-leger/flatlatex/pull/5
> +    (fetchpatch {
> +      url = "https://github.com/jb-leger/flatlatex/commit/992dc851a8c95a8e31691cab73b785d0b8bdbc85.patch";

This hasn't been merged, we'd have to vendor the patch, or use substituteInPlace

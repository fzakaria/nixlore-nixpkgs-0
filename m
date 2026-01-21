From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polyfactory: disable failing test
Date: Wed, 21 Jan 2026 14:45:03 +0000
Message-ID: <482286.rc2712896358@nixpkgs.nixlore.dev>
In-Reply-To: <482286.patch.f5197cc8c5a2@nixpkgs.nixlore.dev>
References: <482286@nixpkgs.nixlore.dev> <482286.patch.f5197cc8c5a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482286#discussion_r2712896358
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polyfactory/default.nix b/pkgs/development/python-modules/polyfactory/default.nix
> @@ -49,6 +49,7 @@ buildPythonPackage rec {
>  
>    disabledTestPaths = [
>      "tests/test_beanie_factory.py"
> +    "tests/test_msgspec_factory.py"

I think this test is failing on Python 3.14 because we're don't have [msgspec 0.20.0](https://github.com/jcrist/msgspec/releases/tag/0.20.0) yet, which adds support for Python 3.14. I've seen similar test failures lately. Could you check if bumping msgspec like in #470239 helps?

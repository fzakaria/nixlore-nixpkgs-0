From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyjwkest: remove 'future' dependency to fix build
Date: Tue, 02 Dec 2025 16:44:31 +0000
Message-ID: <466877.rc2582017958@nixpkgs.nixlore.dev>
In-Reply-To: <466877.rc2580574192@nixpkgs.nixlore.dev>
References: <466877@nixpkgs.nixlore.dev> <466877.rc2580574192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466877#discussion_r2582017958
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjwkest/default.nix b/pkgs/development/python-modules/pyjwkest/default.nix
> @@ -27,7 +26,6 @@ buildPythonPackage rec {
>  
>    buildInputs = [ pytest ];
>    propagatedBuildInputs = [
> -    future

Sure, done. To run the tests, we need to switch from PyPI (release contains no tests) to GitHub (source repository includes tests). The package changed upstream location, and the old version (v1.4.2) does not have a corresponding tag on GitHub, so we need to upgrade to v1.4.4.

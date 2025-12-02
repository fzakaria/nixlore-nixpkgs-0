From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyjwkest: remove 'future' dependency to fix build
Date: Tue, 02 Dec 2025 10:27:25 +0000
Message-ID: <466877.rc2580574192@nixpkgs.nixlore.dev>
In-Reply-To: <466877.patch.dbefe89d9e3c@nixpkgs.nixlore.dev>
References: <466877@nixpkgs.nixlore.dev> <466877.patch.dbefe89d9e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466877#discussion_r2580574192
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjwkest/default.nix b/pkgs/development/python-modules/pyjwkest/default.nix
> @@ -27,7 +26,6 @@ buildPythonPackage rec {
>  
>    buildInputs = [ pytest ];
>    propagatedBuildInputs = [
> -    future

This package doesn't check imports or upstream tests, so we cannot prove it doesn't break. Could you refactor this package a bit and correct these patterns which doesn't seem to be correct now?

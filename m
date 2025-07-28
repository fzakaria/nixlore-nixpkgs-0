From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.chromadb: disable flaky tests
Date: Mon, 28 Jul 2025 15:36:38 +0000
Message-ID: <427892.rc2236992882@nixpkgs.nixlore.dev>
In-Reply-To: <427892.rc2234947473@nixpkgs.nixlore.dev>
References: <427892@nixpkgs.nixlore.dev> <427892.rc2234947473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427892#discussion_r2236992882
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -167,6 +168,7 @@ buildPythonPackage rec {
>      pytestCheckHook
>      sqlite
>      starlette
> +    writableTmpDirAsHomeHook

I'm not sure we've caught all of the flaky/broken tests. The common denominator between many of them is they write to an arbitrary local directory.

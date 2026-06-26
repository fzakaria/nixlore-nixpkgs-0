From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cryptography: disable tests failing with overcommit
Date: Fri, 26 Jun 2026 03:52:05 +0000
Message-ID: <535423.rc3479031709@nixpkgs.nixlore.dev>
In-Reply-To: <535423.patch.6cddca7cc4ef@nixpkgs.nixlore.dev>
References: <535423@nixpkgs.nixlore.dev> <535423.patch.6cddca7cc4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535423#discussion_r3479031709
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -71,12 +87,6 @@ buildPythonPackage rec {
>  
>    pytestFlags = [ "--disable-pytest-warnings" ];
>  
> -  disabledTests = [
> -    # Tries to allocate 1 TiB with vm.overcommit_memory=1
> -    # https://github.com/pyca/cryptography/pull/14782
> -    "test_argon2_malloc_failure"

This was not enough for me, because of the new `test_scrypt_malloc_failure` test having the same problem

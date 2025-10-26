From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beancount: disable broken encryption tests on Darwin
Date: Sun, 26 Oct 2025 20:21:32 +0000
Message-ID: <454388.rc2464095109@nixpkgs.nixlore.dev>
In-Reply-To: <454388.rc2464088499@nixpkgs.nixlore.dev>
References: <454388@nixpkgs.nixlore.dev> <454388.rc2464088499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454388#discussion_r2464095109
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beancount/default.nix b/pkgs/development/python-modules/beancount/default.nix
> @@ -51,6 +52,12 @@ buildPythonPackage rec {
>      mv beancount tests
>    '';
>  
> +  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Cannot run the gpg-agent. If needed, implement as passthru tests.
> +    "tests/utils/encryption_test.py::TestEncryptedFiles::test_read_encrypted_file"
> +    "tests/utils/encryption_test.py::TestLoadIncludesEncrypted::test_include_encrypted"

Sounds good. I just confirmed these test names only happen in one place. Done.

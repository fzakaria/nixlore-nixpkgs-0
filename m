From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-recording: fix test failure
Date: Mon, 02 Nov 2026 17:57:50 +0000
Message-ID: <581988.rc4445847071@nixpkgs.nixlore.dev>
In-Reply-To: <581988.patch.01662759c314@nixpkgs.nixlore.dev>
References: <581988@nixpkgs.nixlore.dev> <581988.patch.01662759c314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581988#discussion_r4445847071
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-recording/default.nix b/pkgs/development/python-modules/pytest-recording/default.nix
> @@ -26,6 +27,17 @@ buildPythonPackage rec {
>      hash = "sha256-S++MnI0GgpQxS6kFkt05kcE4JMW7jyFjJ3o7DhfYoVA=";
>    };
>  
> +  patches = [
> +    # fixes test_pytest_vcr_incompatibility test

I assume this only fixes it because it removes the reference to pluggy? After all, `git bisect` points to fe4909ad88eb8d8e21e25af5bfdd5d1748f2c4e9 being the culprit.

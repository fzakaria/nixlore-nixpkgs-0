From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hyperpyyaml: fix compatibility with ruamel-yaml 0.19
Date: Sun, 05 Apr 2026 23:05:56 +0000
Message-ID: <507090.rc3037470501@nixpkgs.nixlore.dev>
In-Reply-To: <507090.patch.f884062400ed@nixpkgs.nixlore.dev>
References: <507090@nixpkgs.nixlore.dev> <507090.patch.f884062400ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507090#discussion_r3037470501
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyannote-audio/default.nix b/pkgs/development/python-modules/pyannote-audio/default.nix
> @@ -127,6 +130,13 @@ buildPythonPackage rec {
>      # - On x86_64-darwin: Fatal Python error: Illegal instruction
>      "tests/inference_test.py"
>      "tests/test_train.py"
> +  ] ++ lib.optionals (lib.versionAtLeast python.version "3.14") [

`pythonAtLeast`?

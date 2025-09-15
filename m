From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Mon, 15 Sep 2025 11:14:53 +0000
Message-ID: <441728.rc2348668789@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2348594960@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2348594960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2348668789
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -78,13 +100,47 @@ buildPythonPackage rec {
> [...]
> +          import os
> +          os.environ["CC"] = "${stdenv.cc}/bin/gcc"
> +          os.environ["CXX"] = "${stdenv.cc}/bin/g++"
> +
> +          import sys
> +          sys.path.insert(0, "${testSrc}")
> +
> +          ${builtins.readFile "${testSrc}/tests/qlora/test_unsloth_qlora_train_and_merge.py"}

I do not understand this comment, can you be more explicit?

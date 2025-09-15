From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Mon, 15 Sep 2025 14:19:20 +0000
Message-ID: <441728.rc2349170580@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2338118745@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2338118745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2349170580
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -112,19 +127,22 @@ buildPythonPackage rec {
>        cudaPackages312 = cudaPackages.overrideScope (final: prev: {
>          python3Packages = python.pkgs;

This will not splice correct, so when cross compiling this may result in failed builds or broken outputs. This is because the package set attached to the interpreter objects (`python3.pkgs`, `python2.pkgs`, and such) do not splice correctly. To splice correctly you need to the the actual package sets, so the objects like `python3Packages` and such.

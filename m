From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sagelib: remove unused deps
Date: Tue, 28 Oct 2025 11:12:25 +0000
Message-ID: <456366.rc2469112346@nixpkgs.nixlore.dev>
In-Reply-To: <456366.rc2469035839@nixpkgs.nixlore.dev>
References: <456366@nixpkgs.nixlore.dev> <456366.rc2469035839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456366#discussion_r2469112346
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sage/sagelib.nix b/pkgs/by-name/sa/sage/sagelib.nix
> @@ -138,7 +133,6 @@ buildPythonPackage rec {
>      fflas-ffpack
>      flint
>      gap
> -    giac

I reached the wrong conclusion above. Deleting it from `sagelib.nix` and keeping it in `sage-env.nix`/`sage-with-env.nix` is the correct decision for something which is only used at runtime via the `pexpect` interface. It should be a build dep of `sagemath-giac` when I package it, but of course that's not relevant to this PR.

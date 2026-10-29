From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polars: fix forced system dependencies
Date: Thu, 29 Oct 2026 23:21:43 +0000
Message-ID: <580676.rc4418913774@nixpkgs.nixlore.dev>
In-Reply-To: <580676.patch.38ed9802ed2a@nixpkgs.nixlore.dev>
References: <580676@nixpkgs.nixlore.dev> <580676.patch.38ed9802ed2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580676#discussion_r4418913774
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
> @@ -83,6 +83,9 @@ buildPythonPackage (finalAttrs: {
>  
>    buildInputs = [
>      polarsMemoryAllocator
> +    # The mimalloc work-around doesn't seem to work.
> +    # runtime paths do not list mimalloc, and jemalloc is used.
> +    polarsJemalloc

Change mimalloc to polarsJemalloc in args instead, and maybe add meta.problems/meta.broken conditioned on mimalloc? Hydra or github URL if you feel inclined

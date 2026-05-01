From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Make a library
Date: Fri, 01 May 2026 18:43:58 +0000
Message-ID: <515095.c4361004924@nixpkgs.nixlore.dev>
In-Reply-To: <515095@nixpkgs.nixlore.dev>
References: <515095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515095#issuecomment-4361004924
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @spiage Yes that looks promising! The version conflict was one of the issues I had. I checked out that branch though and I'm getting on `nix develop .#usertest`:
> 
> ```
>  error: attribute 'nixos-test-driver' missing
> ```

oh yes, that's my fault, i fixed things around and then left this as is.

The problem  here is that `nixos-test-driver` is an attribute in `pkgs`, and not `pkgs.pythonXPackages`.

This would be fixed if we moved the definition of the `nixos-test-driver` package into the python packages. Are you open to transform your PR towards that? It also seems we would not need the other changes.

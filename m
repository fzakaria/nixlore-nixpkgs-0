From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: add tests
Date: Wed, 03 Dec 2025 11:37:59 +0000
Message-ID: <467255.rc2584772901@nixpkgs.nixlore.dev>
In-Reply-To: <467255.rc2583533926@nixpkgs.nixlore.dev>
References: <467255@nixpkgs.nixlore.dev> <467255.rc2583533926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467255#discussion_r2584772901
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iptables/default.nix b/pkgs/os-specific/linux/iptables/default.nix
> @@ -86,6 +101,62 @@ stdenv.mkDerivation rec {
>        url = "https://git.netfilter.org/iptables";
>        rev-prefix = "v";
>      };
> +
> +    # Tests are run in a VM because they require access to the kernel (to modify rule chains)
> +    tests.withCheck = vmTools.runInLinuxVM (

This was our first idea as well, but it turns out to be quite annoying.

In order to run the tests, we first have to build all the binaries. In order to do that, we need all the dependencies and the build script. It is natural to try and reuse the existing `iptables` derivation, but how do we build it outside the sandbox? 

The usual hack with sourcing the `inputDerivation` doesn't work, because `iptables` is a `__structuredAttrs` derivation. We tried writing a re-implementation of that part of `inputDerivation` logic that also supports `__structuredAttrs`, and handles other edge-cases (let's call it a "standalone derivation builder"), but it's tricky. While writing all that, I stumbled on `build-support/vm`, which seems to fit the needs of this particular test exactly.

If you think it's worth to pursue the "standalone derivation builder" + NixOS tests route, I can go ahead and dig that branch back up.

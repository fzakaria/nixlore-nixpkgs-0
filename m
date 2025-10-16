From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows: makeScope -> makeScopeWithSplicing
Date: Thu, 16 Oct 2025 19:29:20 +0000
Message-ID: <447492.rc2437230029@nixpkgs.nixlore.dev>
In-Reply-To: <447492.rc2437222834@nixpkgs.nixlore.dev>
References: <447492@nixpkgs.nixlore.dev> <447492.rc2437222834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447492#discussion_r2437230029
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
> @@ -3,49 +3,53 @@
> [...]
> +          buildPackages.llvmPackages.clangNoLibcxx
> +        else
> +          buildPackages.gccWithoutTargetLibc.override (old: {
> +            bintools = old.bintools.override {
> +              libc = stdenv.cc.libc;
> +            };
> +            libc = stdenv.cc.libc;
> +          })

I have no clue what this special stdenv is trying to do, so I just grabbed libc from stdenv so it doesn't require the top-level libc as an input. But I'll revert it back to the top-level if that's wrong

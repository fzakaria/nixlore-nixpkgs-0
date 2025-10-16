From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows: makeScope -> makeScopeWithSplicing
Date: Thu, 16 Oct 2025 19:26:28 +0000
Message-ID: <447492.rc2437222834@nixpkgs.nixlore.dev>
In-Reply-To: <447492.patch.1cfbe94e3896@nixpkgs.nixlore.dev>
References: <447492@nixpkgs.nixlore.dev> <447492.patch.1cfbe94e3896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447492#discussion_r2437222834
X-GitHub-Login: Ericson2314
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

you shouldn't need to do this change I don't think? I was happy that I cleaned up the top-level `libc` to be correct in native and cross!

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] swiftPackages.*: build with the default LLVM version
Date: Tue, 02 Sep 2025 05:51:53 +0000
Message-ID: <439408.rc2314978886@nixpkgs.nixlore.dev>
In-Reply-To: <439408.rc2314965100@nixpkgs.nixlore.dev>
References: <439408@nixpkgs.nixlore.dev> <439408.rc2314965100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439408#discussion_r2314978886
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
> @@ -1,13 +1,14 @@
> [...]
> +  llvmPackages,
>    swiftPackages,
>    swift,
>    swiftpm,
>    nix-update-script,
>  }:
>  let
> -  inherit (swiftPackages) stdenv;

Yeah. As mentioned in the commit message, SwiftPM should potentially hard‐code Clang for compiling C code or something. But needing a separate `swiftPackages.stdenv` sucks and I consider this more a problem of the way we’re handling SwiftPM currently (e.g. a separate `swift-crypto` package could override the compiler itself, if we had one).

Since all of this is being rewritten – hopefully for 25.11 – I don’t want to try and do more surgery to clean things up, when a lot of the fundamentals have big issues (like the entanglement between the Swift wrapper and `cc-wrapper`). This was just a blocker for removing old LLVMs that already took way more time than I’d like. The fallback option if we don’t like this is to set `swiftPackages.stdenv` to `llvmPackages.stdenv`, but it’s not required for e.g. `swiftformat` or `protoc-gen-swift`, at least.

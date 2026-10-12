From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Mon, 12 Oct 2026 04:40:32 +0000
Message-ID: <556193.rc4244726233@nixpkgs.nixlore.dev>
In-Reply-To: <556193.r5486600522@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev> <556193.r5486600522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#discussion_r4244726233
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/metal-toolchain/default.nix b/pkgs/os-specific/darwin/metal-toolchain/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    };
> +
> +in
> +lib.makeExtensible (self: {
> +  inherit requireMetalToolchain;
> +
> +  # Metal toolchain 32023.883 (Xcode 26.6, Apple Silicon)
> +  metal-toolchain_26_6 = self.requireMetalToolchain {

>  it is simpler to identify the generation of the toolchain than the component's own internal version

`32023.883` is the actual version of the toolchain. Every package in Nixpkgs uses the actual version of the package and not the version of the tool you're going to use to get the package. Also multiple versions of Xcode download the same toolchain! We will end up duplicating hashes and build versions in this file.

The most common way to test packages in Nixpkgs is using the version check hook which is simply going to run `metal --version` and look for the `version` anywhere in the output. I am planning on adding this hook in a future PR but `26.6` doesn't appear in the output of `metal --version` whereas `32023.883` does.

Instead we can do a mapping or a function where you pass `26.6` and it gives you `metal-toolchain_32023_883`. But I don't recommend doing a mapping now as we only have a single toolchain in this PR.

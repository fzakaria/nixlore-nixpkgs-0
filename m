From: "Kasifrasi" <Kasifrasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Sun, 01 Nov 2026 03:26:05 +0000
Message-ID: <574874.rc4434254934@nixpkgs.nixlore.dev>
In-Reply-To: <574874.rc4375275808@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.rc4375275808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4434254934
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -92,69 +69,154 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +
> +    export CEF_PATH="$NIX_BUILD_TOP/cef"
> +    mkdir -p "$CEF_PATH"
> +
> +    # The Rust bindings expect the runtime libraries and resources in one directory.
> +    # https://github.com/chromiumembedded/cef/blob/be1e15d/tools/distrib/linux/README.minimal.txt
> +    ln -s ${cef-binary}/Release/* ${cef-binary}/Resources/* "$CEF_PATH/"
> +    ln -s ${cef-binary}/include "$CEF_PATH/include"

Thanks for this! I’ve adopted your cefPath approach and the simplified build and install steps, with a few adjustments:
Retained the wrapper’s LD_LIBRARY_PATH for GL, PulseAudio, and GPU drivers.
Preserved all CEF locales to keep the derivation simple. I’d prefer to leave locale pruning out of this rework.
Used stripDebugList for stripping and invoked xz directly.

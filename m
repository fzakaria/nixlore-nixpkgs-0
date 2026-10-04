From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tau-radio: unvendor openssl
Date: Sun, 04 Oct 2026 21:48:35 +0000
Message-ID: <570282.rc4179460942@nixpkgs.nixlore.dev>
In-Reply-To: <570282.patch.b27bef259763@nixpkgs.nixlore.dev>
References: <570282@nixpkgs.nixlore.dev> <570282.patch.b27bef259763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570282#discussion_r4179460942
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tau-radio/package.nix b/pkgs/by-name/ta/tau-radio/package.nix
> @@ -40,14 +41,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    ];
>  
> -  # fatal error: 'opus.h' file not found
> -  env.NIX_CFLAGS_COMPILE = "-I${libopus.dev}/include/opus";
> +  env = {
> +    # fatal error: 'opus.h' file not found
> +    NIX_CFLAGS_COMPILE = "-I${libopus.dev}/include/opus";
> +    OPENSSL_NO_VENDOR = "true";

**note(non-blocking)**: I suppose this is fine, but here we set a string whereas in [the other PR](https://github.com/NixOS/nixpkgs/pull/570283/changes#diff-9af1faacd8d5a9b8cb863873254a0ae5189faff52f2ab2dd5cd21690ef2ade7cR31) we set a boolean, which is a bit inconsistent.

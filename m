From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] treewide: prepare Rust packages for structuredAttrs by putting RUSTFLAGS in env
Date: Wed, 07 Jan 2026 20:10:11 +0000
Message-ID: <475545.rc2669929904@nixpkgs.nixlore.dev>
In-Reply-To: <475545@nixpkgs.nixlore.dev>
References: <475545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475545#discussion_r2669929904
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkrun/package.nix b/pkgs/by-name/li/libkrun/package.nix
> @@ -52,13 +52,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    map (flag: "-C link-arg=" + flag) [
> -      "-Wl,--push-state,--no-as-needed"
> -      ("-lkrunfw" + lib.optionalString (variant != null) "-${variant}")
> -      "-Wl,--pop-state"
> -    ]
> -  );
> +  env = {
> +    RUSTFLAGS = toString (

The commit for libkrun is not needed, I think. It already passes both of the variables via `env`.

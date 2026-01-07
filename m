From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] treewide: prepare Rust packages for structuredAttrs by putting RUSTFLAGS in env
Date: Wed, 07 Jan 2026 20:28:25 +0000
Message-ID: <475545.rc2669976764@nixpkgs.nixlore.dev>
In-Reply-To: <475545.rc2669929904@nixpkgs.nixlore.dev>
References: <475545@nixpkgs.nixlore.dev> <475545.rc2669929904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475545#discussion_r2669976764
X-GitHub-Login: SFrijters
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

That's true, but most (Rust) packages have their env stuff inside a single env attrset, which I think helps with clarity. But I can drop the commit if you want.

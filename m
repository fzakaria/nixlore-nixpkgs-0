From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] treewide: prepare Rust packages for structuredAttrs by putting RUSTFLAGS in env
Date: Wed, 07 Jan 2026 20:31:14 +0000
Message-ID: <475545.rc2669984935@nixpkgs.nixlore.dev>
In-Reply-To: <475545.rc2669929904@nixpkgs.nixlore.dev>
References: <475545@nixpkgs.nixlore.dev> <475545.rc2669929904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475545#discussion_r2669984935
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

My personal preference is for dropping it - because I did not look into how we got there, so it could be that whoever was the author of that preferred it that way for a reason. This is only a slight preference, though - I'd be fine with keeping it with an adjusted commit message, too - right now it is the same commit message as all other commits in here, which does not reflect the difference in implementation.

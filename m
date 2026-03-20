From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: cleanup, fetch upstream certificates patch
Date: Fri, 20 Mar 2026 05:40:09 +0000
Message-ID: <500513.rc2964078833@nixpkgs.nixlore.dev>
In-Reply-To: <500513.rc2943299119@nixpkgs.nixlore.dev>
References: <500513@nixpkgs.nixlore.dev> <500513.rc2943299119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500513#discussion_r2964078833
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
> @@ -25,55 +25,60 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -      nixos = lib.optionalAttrs stdenv.hostPlatform.isLinux nixosTests.ntpd-rs;
> -      version = testers.testVersion {
> -        package = ntpd-rs;
> -        inherit (finalAttrs) version;
> -      };
> -    };
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];

The whole point of verifying the version is to ensure the correct version gets built and installed.  It's useful to catch this error in the upstream CI, since the best practice for semantic versioning is to keep the dev branch having next release version number.  I've seen enough where the upstream maintainers tag a commit but forget to bump the version number in their build system, and that's a bug we need to catch.

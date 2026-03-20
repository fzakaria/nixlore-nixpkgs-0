From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: cleanup, fetch upstream certificates patch
Date: Fri, 20 Mar 2026 00:27:45 +0000
Message-ID: <500513.rc2963414994@nixpkgs.nixlore.dev>
In-Reply-To: <500513.rc2943299119@nixpkgs.nixlore.dev>
References: <500513@nixpkgs.nixlore.dev> <500513.rc2943299119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500513#discussion_r2963414994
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

> i.e., someone overrides the package to an in-development version

In that case, it should be failing.

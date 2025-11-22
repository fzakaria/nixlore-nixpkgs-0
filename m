From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hercules-ci-agent: Fix build on aarch64-darwin
Date: Sat, 22 Nov 2025 14:03:42 +0000
Message-ID: <463879.rc2553153550@nixpkgs.nixlore.dev>
In-Reply-To: <463879.rc2552823055@nixpkgs.nixlore.dev>
References: <463879@nixpkgs.nixlore.dev> <463879.rc2552823055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463879#discussion_r2553153550
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -277,6 +277,20 @@
> [...]
> +      # it during Template Haskell compilation on Darwin.
> +      # See https://github.com/NixOS/nixpkgs/issues/461651
> +      ++
> +        lib.optionals
> +          (
> +            stdenv.targetPlatform.isDarwin
> +            && lib.versionAtLeast version "9.10"
> +            && lib.versionOlder version "9.11"

Patch does not apply cleanly. I've added comments and I'll help out with 9.12

From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swiftlint: convert to finalAttrs, add linux support, tests and update script
Date: Wed, 15 Apr 2026 07:12:08 +0000
Message-ID: <510095.rc3084614907@nixpkgs.nixlore.dev>
In-Reply-To: <510095.rc3084404206@nixpkgs.nixlore.dev>
References: <510095@nixpkgs.nixlore.dev> <510095.rc3084404206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510095#discussion_r3084614907
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swiftlint/package.nix b/pkgs/by-name/sw/swiftlint/package.nix
> @@ -43,7 +53,25 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +      lint =
> +        runCommand "swiftlint-test-lint"
> +          {
> +            nativeBuildInputs = [ finalAttrs.finalPackage ];
> +          }
> +          ''
> +            printf "class test{}\n\nvar a = 1" > test.swift
> +            swiftlint lint test.swift > output.txt 2>&1 || true

Well spotted!

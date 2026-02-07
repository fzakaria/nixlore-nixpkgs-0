From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Add required attributes to package call
Date: Sat, 07 Feb 2026 12:56:20 +0000
Message-ID: <487754.c3864472288@nixpkgs.nixlore.dev>
In-Reply-To: <487754@nixpkgs.nixlore.dev>
References: <487754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487754#issuecomment-3864472288
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for this is that this is a package function that is normalized to python inputs, so it has to be called with `pkgs.python3Packages.callPackage` instead of the normal callPackage function.

The true fix for this might be to make the test driver a true `pkgs.python3Package.nixos-test-driver` package in the normal package tree and then you would be able to run `nix-shell . -A pkgs.python3Packages.nixos-test-driver` or similar.

The short fix however is to run `pkgs.python3Packages.callPackage` in your PR and then it should work.

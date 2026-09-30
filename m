From: "Sulroy" <Sulroy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddccontrol-db: 20260922 -> 20260928
Date: Wed, 30 Sep 2026 18:02:43 +0000
Message-ID: <568517.rc4147747011@nixpkgs.nixlore.dev>
In-Reply-To: <568517.rc4144135624@nixpkgs.nixlore.dev>
References: <568517@nixpkgs.nixlore.dev> <568517.rc4144135624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568517#discussion_r4147747011
X-GitHub-Login: Sulroy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddccontrol-db/package.nix b/pkgs/by-name/dd/ddccontrol-db/package.nix
> @@ -6,24 +6,50 @@
> [...]
>    fetchFromGitHub,
> +  rustPlatform,
>  }:
> +let
> +  # Keep in sync with .ci/ddccontrol-dbgen.rev
> +  dbgenRev = "96f8e32e36a287fcfbe349a2553ec336f55e90d9";
> +
> +  ddccontrol-dbgen = rustPlatform.buildRustPackage (finalAttrs: {

Because I first solved the build issue in an overlay, and copied the thought process for the package :\

But here it makes much more sense to expose ddccontrol-dbgen as an attribute that users can override for whatever reason :+1: .

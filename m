From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: set CPE
Date: Sun, 29 Nov 2026 19:22:54 +0000
Message-ID: <594263.rc4732799668@nixpkgs.nixlore.dev>
In-Reply-To: <594263.rc4726140588@nixpkgs.nixlore.dev>
References: <594263@nixpkgs.nixlore.dev> <594263.rc4726140588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594263#discussion_r4732799668
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -588,5 +588,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # error: ‘isnanf’ was not declared in this scope
>      broken = !atLeast11 && stdenv.hostPlatform.isMusl;
> +
> +    identifiers.cpeParts = {
> +      product = "openjdk";
> +      vendor = "oracle";
> +      inherit version;
> +      update = "*";

While [the CPE search I used](https://cpe.gcve.eu/?page=20&product_q=jdk#results) proposes 514 as update number, I get CPEs dating back to 2015. The most promising result I found was ` 'cpe:2.3:a:oracle:jdk:1.8.0_514:*:*:*:*:*:*:*'` that gave me CVE-2009-1103 as only match :melting_face: 

So yeah, we could do this. But honestly, why is Java8 doing something so unhinged here? Like, 1.8.0_514 doesn't look anything close to whatever the current git tag is (I'm aware that Java 8 is in some contexts referred to as 1.8, but that doesn't help). I'm not sure what to do, "parse" the git rev and hope for the best? I'm honestly wondering if we should ignore it (perhaps not even set this thing for v8).

Do we expect this to happen for other LTS JDK to happen when they're deep down in the oldstable swamp? If not I'm leaning even more towards skipping jdk8 here and do the trivial thing for most users.

Wdyt?

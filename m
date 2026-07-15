From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: disable ntl threading on darwin
Date: Wed, 15 Jul 2026 03:13:11 +0000
Message-ID: <541155.rc3584219207@nixpkgs.nixlore.dev>
In-Reply-To: <541155.rc3568203870@nixpkgs.nixlore.dev>
References: <541155@nixpkgs.nixlore.dev> <541155.rc3568203870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541155#discussion_r3584219207
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sage/sage-env.nix b/pkgs/by-name/sa/sage/sage-env.nix
> @@ -179,12 +181,17 @@ writeTextFile rec {
> [...]
> +        [
> +          stdenv.cc.libc
> +          singular
> +          giac
> +          gap
> +        ]
> +        ++ lib.optionals isDarwinAarch64 [
> +          maxima.lisp-compiler

This works in fact and sage still works without this sage-env.nix edit; opening a separate PR for the ecl fix.

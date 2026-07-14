From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: disable ntl threading on darwin
Date: Tue, 14 Jul 2026 02:00:10 +0000
Message-ID: <541155.rc3575533393@nixpkgs.nixlore.dev>
In-Reply-To: <541155.rc3568203870@nixpkgs.nixlore.dev>
References: <541155@nixpkgs.nixlore.dev> <541155.rc3568203870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541155#discussion_r3575533393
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

Just to be sure I will re-test on top of master and report if this is still solving issues.

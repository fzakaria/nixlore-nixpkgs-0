From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: disable ntl threading on darwin
Date: Tue, 14 Jul 2026 01:59:30 +0000
Message-ID: <541155.rc3575531047@nixpkgs.nixlore.dev>
In-Reply-To: <541155.rc3568203870@nixpkgs.nixlore.dev>
References: <541155@nixpkgs.nixlore.dev> <541155.rc3568203870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541155#discussion_r3575531047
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

In my attempts to run sage off nixpkgs-26.05-darwin branch, sage starts but as soon as you want to solve some equations it fails with a dynamic linking error. Minimal repro:

```
x = var('x')
solve(x+1==2, x)
```

This attempts to load Maxima which depends on libecl (I understand it is the Embedded Common Lisp), not to be confused with eclib mentioned in this PR (something totally different).

So then the Darwin system cannot find/resolve the dynamic library for the ECL lisp.

This quick fix piggy-backs on existing DYLD_LIBRARY_PATH but I am not sure this is the correct approach in the first place, it seems to be a workaround. There is a way for shared libraries on MacOS to specify where dependent libraries are without resorting to env var manipulation. Unfortunately I have not had time to look deeper into how it is done. Things are complicated here because these are in effect Python extensions, that is `sage` runs `Python` which imports Python modules which in turn import a chain of native libraries.

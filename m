From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate python3Packages with toPythonApplication to by-name
Date: Fri, 31 Oct 2025 07:31:51 +0000
Message-ID: <454559.rc2480385902@nixpkgs.nixlore.dev>
In-Reply-To: <454559.rc2479168948@nixpkgs.nixlore.dev>
References: <454559@nixpkgs.nixlore.dev> <454559.rc2479168948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454559#discussion_r2480385902
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acquire/package.nix b/pkgs/by-name/ac/acquire/package.nix
> @@ -0,0 +1 @@
> +{ python3Packages }: with python3Packages; toPythonApplication acquire

(you lost the `toPythonApplication` along the way, but that's a minor detail)

You can probably simplify with `intersectAttrs`?

There's a problem with that approach, though: You won't get any error anymore when passing arguments that are not part of the package's override interface.

Aka:

```
nix-repl> hello.override { foo = "bar"; }
       error: function 'anonymous lambda' called with unexpected argument 'foo'
```

This will just silently ignored `foo`, right?

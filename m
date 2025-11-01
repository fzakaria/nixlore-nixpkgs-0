From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate python3Packages with toPythonApplication to by-name
Date: Sat, 01 Nov 2025 16:45:25 +0000
Message-ID: <454559.rc2483792545@nixpkgs.nixlore.dev>
In-Reply-To: <454559.rc2479168948@nixpkgs.nixlore.dev>
References: <454559@nixpkgs.nixlore.dev> <454559.rc2479168948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454559#discussion_r2483792545
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acquire/package.nix b/pkgs/by-name/ac/acquire/package.nix
> @@ -0,0 +1 @@
> +{ python3Packages }: with python3Packages; toPythonApplication acquire

It can be simplified to at least

```nix
{ lib, python3Packages, ... }@args:

let
  inherit (python3Packages.somePkg) override;
in

python3Packages.toPythonApplication (
  override (
    removeAttrs args [
      "lib"
      "python3Packages"
    ]
    // lib.intersectAttrs (lib.functionArgs override) args
  )
)
```

…which could potentially be abstracted into e.g.

```nix
{ python3Packages, ... }@args: python3Packages.applicationPackage python3Packages.somePkg args
```

at the risk of breaking if you add more arguments (e.g. for default overrides), or something like

```nix
let
  f =
    { python3Packages, ... }@args: python3Packages.applicationPackage python3Packages.somePkg f args;
in
f
```

But I agree that none of these are satisfying; this is just working around the `by-name` override interface not being great, which we should fix and which I am currently in the “thinking really hard about the problem” stage of trying to address.

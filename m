From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake: split into multiple files
Date: Thu, 14 Aug 2025 15:06:12 +0000
Message-ID: <433695.rc2276904793@nixpkgs.nixlore.dev>
In-Reply-To: <433695.patch.af366f391d85@nixpkgs.nixlore.dev>
References: <433695@nixpkgs.nixlore.dev> <433695.patch.af366f391d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433695#discussion_r2276904793
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -6,251 +6,42 @@
> [...]
> +      imports = lib.mapAttrs (name: path_: import path_ { inherit imports lib self; }) {
> +        lib = ./lib/flake-support.nix;
> +        pkgs = ./pkgs/top-level/flake-support.nix;
> +        nixos = ./nixos/flake-support.nix;
> +        doc = ./doc/flake-support.nix;
> +        devShell = ./flake/dev-shell.nix;
> +        formatter = ./flake/formatter.nix;
> +      };

This `foldl recursiveUpdate` causes all `import` calls to happen.
If we add knowledge in this file about which modules contain what, we can be a bit more efficient.
(also I find it easier to read without the mapAttrs)

```nix
let
  args = { inherit imports lib self; };
  # By inheriting specific attributes from the import, we don't need to perform
  # the input in order to know whether we need it for any given flake output attribute.
  imports = {
    lib = { inherit (import ./lib args) lib; };
    pkgs = { inherit (import ./pkgs/top-level/flake-support.nix args) legacyPackages checks; };
    # ...
  };
  outputs = ...; # as before
in
  outputs
```

This makes the optimization apply to not just `legacyPackages` but also `lib` and all the other attributes, without having to explain as much (I think).

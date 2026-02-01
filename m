From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake: split into multiple files
Date: Sun, 01 Feb 2026 02:47:53 +0000
Message-ID: <433695.rc2750433975@nixpkgs.nixlore.dev>
In-Reply-To: <433695.patch.af366f391d85@nixpkgs.nixlore.dev>
References: <433695@nixpkgs.nixlore.dev> <433695.patch.af366f391d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433695#discussion_r2750433975
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -1,256 +1,54 @@
> [...]
> +      directories = {
> +        lib = import ./lib/flake-support.nix args;
> +        pkgs = import ./pkgs/top-level/flake-support.nix args;
> +        nixos = import ./nixos/flake-support.nix args;
> +        doc = import ./doc/flake-support.nix args;
> +        devShell = import ./flake/dev-shell.nix args;
> +        formatter = import ./flake/formatter.nix args;
> +      };

This could be written as:


```suggestion
      directories = builtins.mapAttrs (_: file: import file args) {
        lib = ./lib/flake-support.nix;
        pkgs = ./pkgs/top-level/flake-support.nix;
        nixos = ./nixos/flake-support.nix;
        doc = ./doc/flake-support.nix;
        devShell = ./flake/dev-shell.nix;
        formatter = ./flake/formatter.nix;
      };
```

If we're confident we will always be able to pass the same `args` to all of these.

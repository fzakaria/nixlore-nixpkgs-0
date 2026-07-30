From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Thu, 30 Jul 2026 23:36:18 +0000
Message-ID: <544993.rc3686973564@nixpkgs.nixlore.dev>
In-Reply-To: <544993.patch.78d12f54ec83@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.patch.78d12f54ec83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r3686973564
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide-server/default.nix b/pkgs/development/rocq-modules/rocqide-server/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  rocq-core,
> +  version ? null,
> +}:
> +
> +mkRocqDerivation rec {
> +  pname = "rocqide-server";
> +  owner = "rocq-prover";
> +  inherit version;

Ok the `version` problem is only a problem because of the `inherit version;` line, if you run a shell with :

```nix
let
  pkgs = import nixpkgs { inherit system; };

  rocqPkgs = pkgs.rocqPackages.overrideScope (
    self: super: {
      rocq-core = super.rocq-core.override { version = "9.2"; };
    }
  );
in
{
  default = pkgs.mkShell {
    packages = with rocqPkgs; [
      rocqide
      rocq-core
      stdlib
    ];
  };
}
```

The version used is indeed 9.2 for the built RocqIDE
```
$ rocqide --version
RocqIDE, version 9.2
```

So replacing with `rocq-core.version` if the input version is `null` should fix the problem

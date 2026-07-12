From: "kacper-uminski" <kacper-uminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: add kacper-uminski, pyml: 20231101 -> 20250807, infer: init at 1.3.0, codechecker: 6.24.0 -> 6.28.0
Date: Sun, 12 Jul 2026 19:17:42 +0000
Message-ID: <535237.rc3566948639@nixpkgs.nixlore.dev>
In-Reply-To: <535237.rc3566916571@nixpkgs.nixlore.dev>
References: <535237@nixpkgs.nixlore.dev> <535237.rc3566916571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535237#discussion_r3566948639
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/infer/package.nix b/pkgs/by-name/in/infer/package.nix
> @@ -0,0 +1,247 @@
> [...]
> +  };
> +
> +  # We need to use 5.3 because stdcompat (a transitive ocaml dependency) is
> +  # broken on 5.4
> +  ocamlPackages = ocaml-ng.ocamlPackages_5_3.overrideScope (
> +    self: super: {
> +      # Newer ppxlib removed a function needed by 0.36
> +      ppxlib = super.ppxlib.override { version = "0.34.0"; };

[`ocamlPackages.ppxlib`](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/development/ocaml-modules/ppxlib/default.nix) declares a bunch of versions via a big attrset of hashes, so adding one here does not seem necessary, IMO.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpflinter: init at v0.1.5
Date: Sat, 03 Jan 2026 04:24:57 +0000
Message-ID: <474393.rc2658707509@nixpkgs.nixlore.dev>
In-Reply-To: <474393.patch.9cd450cb98c5@nixpkgs.nixlore.dev>
References: <474393@nixpkgs.nixlore.dev> <474393.patch.9cd450cb98c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474393#discussion_r2658707509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpflinter/package.nix b/pkgs/by-name/bp/bpflinter/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      name = "add_cargo_lock.patch";
> +      url = "https://github.com/fzakaria/bpflint/commit/99e4c3389709c534e09ecbb0cd9bf87b594fb735.patch";
> +      hash = "sha256-dwDdxzICSYTUspJJQwoGCjyhOPX0CLwyZZyd7AondGg=";
> +    })
> +  ];
> +
> +  cargoHash = "sha256-OChF679ZzbzgM6gj4PInQxk/hQi4dxYxHYGLlKwh2Ko=";
> +

```suggestion
  src = fetchFromGitHub {
    owner = "d-e-s-o";
    repo = "bpflint";
    tag = "v${finalAttrs.version}";
    hash = "sha256-9UC13hHfOm9/bZv0eLTLO1ncf97ST9EUSNqmN12JJ1Q=";
  };

  cargoPatches = [
    (fetchpatch {
      name = "add_cargo_lock.patch";
      url = "https://github.com/fzakaria/bpflint/commit/99e4c3389709c534e09ecbb0cd9bf87b594fb735.patch";
      hash = "sha256-dwDdxzICSYTUspJJQwoGCjyhOPX0CLwyZZyd7AondGg=";
    })
  ];

  cargoHash = "sha256-OChF679ZzbzgM6gj4PInQxk/hQi4dxYxHYGLlKwh2Ko=";

  cargoBuildFlags = [
    "-p"
    "bpflinter"
  ];

  passthru.updateScript = nix-update-script { };
```

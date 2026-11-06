From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Fri, 06 Nov 2026 10:55:20 +0000
Message-ID: <481455.rc4491665361@nixpkgs.nixlore.dev>
In-Reply-To: <481455.patch.6ba2f8642bfd@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev> <481455.patch.6ba2f8642bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#discussion_r4491665361
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  cargoHash = "sha256-t+Ppfw+Zx1fXOksm9IXxrvR6Qoy9bhuEVGtcwrTwD00=";
> +  buildFeatures = [ "gui" ];
> +  cargoBuildFlags = [
> +    "--bin"
> +    "cfait"
> +    "--bin"
> +    "cfait-gui"
> +  ];

```suggestion
```

Nit: This code is not required. `rustPlatform.buildRustPackage` defaults `buildNoDefaultFeatures` to `false`, and the default feature in the `Cargo.toml` is `tui`. By setting `buildFeatures = ["gui"]`, we get both the TUI and the GUI built.

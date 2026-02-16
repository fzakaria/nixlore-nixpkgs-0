From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-guppy: unstable-2023-10-04 -> 0.17.25, adopt
Date: Mon, 16 Feb 2026 01:34:33 +0000
Message-ID: <490738.rc2810329730@nixpkgs.nixlore.dev>
In-Reply-To: <490738.patch.ec3b7d3ae1b6@nixpkgs.nixlore.dev>
References: <490738@nixpkgs.nixlore.dev> <490738.patch.ec3b7d3ae1b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490738#discussion_r2810329730
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-guppy/package.nix b/pkgs/by-name/ca/cargo-guppy/package.nix
> @@ -27,19 +28,23 @@ rustPlatform.buildRustPackage {
> [...]
>    ];
> +
>    cargoTestFlags = [
>      "-p"
>      "cargo-guppy"
>    ];
>  
> +  passthru.updateScript = nix-update-script { };

This update script doesn't work, as nix-update will try to set version to (at the moment) `target-spec-3.5.7`:

```suggestion
  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version-regex=guppy-(.*)" ];
  };
```

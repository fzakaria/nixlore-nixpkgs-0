From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-pass-cli: 2.7.0 -> 2.7.1
Date: Wed, 18 Nov 2026 22:50:28 +0000
Message-ID: <529921.rc4621944343@nixpkgs.nixlore.dev>
In-Reply-To: <529921.patch.13039096c6de@nixpkgs.nixlore.dev>
References: <529921@nixpkgs.nixlore.dev> <529921.patch.13039096c6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529921#discussion_r4621944343
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
> @@ -1,49 +1,53 @@
> [...]
> +
> +  cargoHash = "sha256-kih+CY2l89FTaMy/HPar1FxYfi6WKTg6S+90gHH5wSI=";
> +
> +  postPatch = ''
> +    # pass-uniffi-bindgen generates the Python bindings via maturin; its source
> +    # directory is not published in the GitHub repo, so it can't be a member
> +    sed -i '/uniffi-bindgen/d' Cargo.toml
> +  '';

```suggestion
  # pass-uniffi-bindgen generates the Python bindings via maturin; its source
  # directory is not published in the GitHub repo, so it can't be a member
  postPatch = ''
    sed -i '/uniffi-bindgen/d' Cargo.toml
  '';
```
Nit: Have the comment outside the nix string.

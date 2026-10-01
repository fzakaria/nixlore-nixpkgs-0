From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materia-theme: reinit without gtk-engine-murrine
Date: Thu, 01 Oct 2026 18:20:26 +0000
Message-ID: <556957.rc4158902083@nixpkgs.nixlore.dev>
In-Reply-To: <556957.patch.b9f2f1ad9f48@nixpkgs.nixlore.dev>
References: <556957@nixpkgs.nixlore.dev> <556957.patch.b9f2f1ad9f48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556957#discussion_r4158902083
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materia-theme/package.nix b/pkgs/by-name/ma/materia-theme/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  # The GTK2 theme needs gtk-engine-murrine, which is no longer packaged.
> +  postPatch = ''
> +    substituteInPlace src/meson.build \
> +      --replace-fail "subdir('gtk-2.0')" ""
> +  '';
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };

`--version=branch` is for `0-unstable-` pins, not for a tag. Running it rewrites the version to `20210322-unstable-2024-06-16` and then fails, since no such tag exists. Plain `nix-update-script { }` reports no change here, as expected.

The fork inherits this through `overrideAttrs`, so it needs its own `passthru.updateScript` to keep `--version=branch`.

```suggestion
  passthru.updateScript = nix-update-script { };
```

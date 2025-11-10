From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filera: init at 0.4.6
Date: Mon, 10 Nov 2025 05:08:28 +0000
Message-ID: <458290.rc2508730875@nixpkgs.nixlore.dev>
In-Reply-To: <458290.patch.200f9c50d3e2@nixpkgs.nixlore.dev>
References: <458290@nixpkgs.nixlore.dev> <458290.patch.200f9c50d3e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458290#discussion_r2508730875
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filera/package.nix b/pkgs/by-name/fi/filera/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    cargo-tauri.hook
> +    nodejs
> +    npmHooks.npmConfigHook
> +    pkg-config
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [

```suggestion
  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [ wrapGAppsHook4 ];

  buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
```

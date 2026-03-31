From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arnis: init at 2.6.0
Date: Tue, 31 Mar 2026 17:14:28 +0000
Message-ID: <505157.rc3017219325@nixpkgs.nixlore.dev>
In-Reply-To: <505157.patch.8138e69f7f37@nixpkgs.nixlore.dev>
References: <505157@nixpkgs.nixlore.dev> <505157.patch.8138e69f7f37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505157#discussion_r3017219325
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arnis/package.nix b/pkgs/by-name/ar/arnis/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  nativeBuildInputs = [
> +    cargo-tauri.hook
> +
> +    pkg-config
> +  ]
> +  ++ lib.optional stdenv.hostPlatform.isLinux wrapGAppsHook4;
> +
> +  buildInputs = lib.optional stdenv.hostPlatform.isLinux webkitgtk_4_1;

```suggestion
  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
    webkitgtk_4_1
  ];
```

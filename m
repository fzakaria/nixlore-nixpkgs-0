From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sjmcl: init at 1.5.0
Date: Thu, 03 Dec 2026 23:22:16 +0000
Message-ID: <594593.rc4792987162@nixpkgs.nixlore.dev>
In-Reply-To: <594593.patch.636a35bdeeec@nixpkgs.nixlore.dev>
References: <594593@nixpkgs.nixlore.dev> <594593.patch.636a35bdeeec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594593#discussion_r4792987162
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  nodejs,
> +  pnpm,
> +  pnpmConfigHook,
> +  fetchPnpmDeps,
> +  pkg-config,
> +  rustPlatform,
> +  webkitgtk_4_1,
> +  wrapGAppsHook4,

Tauri with `webkitgtk_4_1` uses GTK 3 rather than GTK 4, so let's use `wrapGAppsHook3` here (and in `nativeBuildInputs` below) to avoid pulling in `gtk4` unnecessarily.

```suggestion
  wrapGAppsHook3,
```

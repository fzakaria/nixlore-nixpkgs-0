From: "FrdrCkII" <FrdrCkII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sjmcl: init at 1.5.0
Date: Fri, 04 Dec 2026 02:48:36 +0000
Message-ID: <594593.rc4794530427@nixpkgs.nixlore.dev>
In-Reply-To: <594593.rc4792987162@nixpkgs.nixlore.dev>
References: <594593@nixpkgs.nixlore.dev> <594593.rc4792987162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594593#discussion_r4794530427
X-GitHub-Login: FrdrCkII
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

If I understand `wrapGAppsHook` correctly, they're almost identical, except for the fallback GTK version pulled into the closure. The GTK actually used by the program is linked to `webkitgtk_4_1` during cargo compilation, not the fallback GTK provided by `wrapGAppsHook`, so `wrapGAppsHook`'s version doesn't actually matter. Since the [manual](https://nixos.org/manual/nixpkgs/unstable/#tauri-hook) recommends `wrapGAppsHook4`, I think using `wrapGAppsHook4` makes sense.

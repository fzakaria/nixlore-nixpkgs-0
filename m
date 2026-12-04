From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sjmcl: init at 1.5.0
Date: Fri, 04 Dec 2026 02:56:36 +0000
Message-ID: <594593.rc4794593346@nixpkgs.nixlore.dev>
In-Reply-To: <594593.rc4792987162@nixpkgs.nixlore.dev>
References: <594593@nixpkgs.nixlore.dev> <594593.rc4792987162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594593#discussion_r4794593346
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

Fair point on the manual example; that's likely a minor oversight in the docs.

The practical difference is that `wrapGAppsHook4` propagates `gtk4` and bakes its schema path into `XDG_DATA_DIRS` in the wrapper, which unnecessarily pulls `gtk4` into the runtime closure (whereas `gtk3` is already in the closure via `webkitgtk_4_1`).

That said, it won't break anything at runtime, so I'm fine treating this as a non-blocking nit if you prefer to follow the manual.

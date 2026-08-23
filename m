From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Sun, 23 Aug 2026 21:39:56 +0000
Message-ID: <555814.rc3839668399@nixpkgs.nixlore.dev>
In-Reply-To: <555814.rc3839592919@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev> <555814.rc3839592919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#discussion_r3839668399
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code-desktop/package.nix b/pkgs/by-name/t3/t3code-desktop/package.nix
> @@ -0,0 +1,156 @@
> +{
> +  lib,
> +  stdenv,
> +  symlinkJoin,
> +  makeBinaryWrapper,
> +  copyDesktopItems,
> +  makeDesktopItem,
> +  electron_41,

Done in 8938a54: bumped to `electron_43`.

Upstream pins `electron: 41.5.0` exactly (`apps/desktop/package.json`, master and v0.0.33), so this is a forced major jump given #555100 — but it works: built against `electron_43` and smoke-launched under wayland; the main window comes up and the process stays stable (isolated `HOME`/`T3CODE_HOME`). Left pinned to `electron_43` rather than unpinned so a future EOL shows up as an explicit rebuild.

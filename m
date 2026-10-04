From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sun, 04 Oct 2026 18:01:33 +0000
Message-ID: <491344.rc4178714294@nixpkgs.nixlore.dev>
In-Reply-To: <491344.rc3523263015@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.rc3523263015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r4178714294
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +        'async function prepareWin()' \
> +        'async function _disabled_prepareWin()'
> +
> +    # Skip electron-rebuild postinstall (prebuilt native addons via prebuilds/)
> +    substituteInPlace src/main/postinstall.mjs \
> +      --replace-fail \
> +        'process.exit(0);' \
> +        'process.exit(0);' \

Removed that no-op substitution. The current package no longer patches postinstall with an identical search and replacement.

AI-assisted: OpenCode (Sol-6.1).

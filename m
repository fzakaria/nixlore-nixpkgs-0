From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Fri, 30 Jan 2026 21:50:19 +0000
Message-ID: <482846.rc2748098505@nixpkgs.nixlore.dev>
In-Reply-To: <482846.patch.0422085da960@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev> <482846.patch.0422085da960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#discussion_r2748098505
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/citron-emu/package.nix b/pkgs/by-name/ci/citron-emu/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +  vulkan-headers,
> +  vulkan-loader,
> +  simpleini,
> +  zlib,
> +  vulkan-memory-allocator,
> +  zstd,
> +  unzip,
> +  withDiscordPresence ? true,

`discord-rpc` is so [deprecated](https://github.com/discord/discord-rpc?tab=readme-ov-file#deprecation-notice) that [its replacement](https://discord.com/developers/docs/developer-tools/game-sdk) is deprecated. I would default it to false to avoid potential problems when it eventually breaks/becomes vulnerable.
```suggestion
  withDiscordPresence ? false,
```

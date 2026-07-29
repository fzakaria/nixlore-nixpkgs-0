From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Wed, 29 Jul 2026 00:23:01 +0000
Message-ID: <491344.rc3670088791@nixpkgs.nixlore.dev>
In-Reply-To: <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r3670088791
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,434 @@
> [...]
> +      pnpm nx run @vortex/main:build --output-style=stream --parallel=1
> +
> +    # Do not bundle plugins that cannot be built reproducibly on Linux.
> +    rm -rf \
> +      src/main/build/bundledPlugins/gamebryo-archive-check \
> +      src/main/build/bundledPlugins/gamebryo-plugin-indexlock \
> +      src/main/build/bundledPlugins/mtframework-arc-support \
> +      src/main/build/bundledPlugins/quickbms-support

Could we make this overridable via a drv-attr (list)? E.g. something like:
```nix
disabledPlugins = [
  "gamebryo-archive-check"
  "gamebryo-plugin-indexlock"
  "mtframework-arc-support"
  "quickbms-support"
];
```
```bash
rm -rf "''${disabledPlugins[@]/#/src/main/build/bundledPlugins/}"
```

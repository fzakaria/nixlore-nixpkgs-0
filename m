From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 18:38:13 +0000
Message-ID: <463237.rc2543151353@nixpkgs.nixlore.dev>
In-Reply-To: <463237.r3484172279@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.r3484172279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2543151353
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    longDescription = ''
> +      Allows you to have multiple, separate instances of Minecraft (each with
> +      their own mods, texture packs, saves, etc) and helps you manage them and
> +      their associated options with a simple interface.
> +    '';
> +    homepage = "https://projtlauncher.yongdohyun.org.tr/";
> +    changelog = "https://github.com/Project-Tick/ProjT-Launcher/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.gpl3orlater;

```suggestion
    license = with lib.licenses; [
      gpl3Plus
      gpl3Only
      asl20
      cc-by-sa-40
    ];
```
Prism Launcher is licensed under GPL3 **ONLY**(you cannot remove this)(`gpl3Only`), the previous MultiMC codebase it was forked from is licensed under Apache Software License 2.0(`asl20`), and Prism Launcher's assets are licensed under CC-BY-SA 4.0(`cc-by-sa-40`). Also in nixpkgs, GPL3 Or Later is called `gpl3Plus`, not `gpl3orlater`(which would violate our camelCase naming convention anyways)

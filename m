From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plezy: add opt-in workaround for aarch64-linux 16K page size bug
Date: Thu, 14 May 2026 15:30:39 +0000
Message-ID: <519986.rc3242432883@nixpkgs.nixlore.dev>
In-Reply-To: <519986.patch.3a43b7e82e69@nixpkgs.nixlore.dev>
References: <519986@nixpkgs.nixlore.dev> <519986.patch.3a43b7e82e69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519986#discussion_r3242432883
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
> @@ -102,6 +104,26 @@ let
> [...]
> +      # Opt-in workaround for invisible text on aarch64-linux systems with 16K page size kernels
> +      # (e.g. Asahi Linux). Text was invisible; bundling the font as a Dart asset fixed it,
> +      # likely related to libflutter_linux_gtk.so being compiled with 4K page alignment only.
> +
> +      mkdir -p assets/fonts
> +      # Dynamically locate the Noto CJK font, as the Nixpkgs file name changes depending on variable font options
> +      FONT_PATH=$(find ${noto-fonts-cjk-sans}/share/fonts -type f -name "NotoSansCJK*.ttc" | head -n 1)
> +      cp "$FONT_PATH" assets/fonts/NotoSans.ttc

I think you may want to use something like:
```
install -Dm644 ${noto-fonts-cjk-sans}/share/fonts/opentype/noto-cjk/NotoSansCJK-Regular.ttc assets/fonts/NotoSans.ttc
```

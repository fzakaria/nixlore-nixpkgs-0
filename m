From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plezy: add opt-in workaround for aarch64-linux 16K page size bug
Date: Thu, 14 May 2026 15:23:03 +0000
Message-ID: <519986.rc3242383727@nixpkgs.nixlore.dev>
In-Reply-To: <519986.patch.3a43b7e82e69@nixpkgs.nixlore.dev>
References: <519986@nixpkgs.nixlore.dev> <519986.patch.3a43b7e82e69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519986#discussion_r3242383727
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
> @@ -102,6 +104,26 @@ let
> [...]
> +        --replace-warn "useMaterial3: true," "useMaterial3: true, fontFamily: 'NotoSans'," \
> +        --replace-warn ".apply(bodyColor: c.text, displayColor: c.text)" ".apply(fontFamily: 'NotoSans', bodyColor: c.text, displayColor: c.text)"
> +
> +      echo "" >> pubspec.yaml
> +      echo "  fonts:" >> pubspec.yaml
> +      echo "    - family: NotoSans" >> pubspec.yaml
> +      echo "      fonts:" >> pubspec.yaml
> +      echo "        - asset: assets/fonts/NotoSans.ttc" >> pubspec.yaml

I would recommend vendor this as .patch file then invoke them through `patches = [];` with conditional gating.

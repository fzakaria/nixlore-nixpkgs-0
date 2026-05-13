From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: use the bundled Electron in Obsidian binary instead of from nixpkgs
Date: Wed, 13 May 2026 13:25:26 +0000
Message-ID: <519466.rc3234600014@nixpkgs.nixlore.dev>
In-Reply-To: <519466.patch.f6a378a44df2@nixpkgs.nixlore.dev>
References: <519466@nixpkgs.nixlore.dev> <519466.patch.f6a378a44df2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519466#discussion_r3234600014
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
> @@ -77,22 +76,67 @@ let
> [...]
> -      makeWrapper ${electron_39}/bin/electron $out/bin/obsidian \
> -        --add-flags $out/share/obsidian/app.asar \
> +
> +      mkdir -p $out/bin $out/share/obsidian
> +      cp -a ./* $out/share/obsidian/
> +
> +      OBSIDIAN_BIN="$out/share/obsidian/obsidian"
> +      chmod +x "$OBSIDIAN_BIN"

shouldn't the binary already be executable?

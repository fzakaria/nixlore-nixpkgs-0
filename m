From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine: Build from source
Date: Sun, 15 Feb 2026 13:39:17 +0000
Message-ID: <470804.rc2809308781@nixpkgs.nixlore.dev>
In-Reply-To: <470804.patch.ff3a83476cde@nixpkgs.nixlore.dev>
References: <470804@nixpkgs.nixlore.dev> <470804.patch.ff3a83476cde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470804#discussion_r2809308781
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caffeine/package.nix b/pkgs/by-name/ca/caffeine/package.nix
> @@ -1,28 +1,69 @@
> [...]
> +      highlightactive@2x.png \
> +      highlighted.png \
> +      highlighted@2x.png \
> +      inactive.png \
> +      inactive@2x.png \
> +      $APPDIR/Contents/Resources
> +    # Remove execute permission on resource files
> +    find $APPDIR/Contents/Resources -type f -exec chmod a-x {} +

Prefer `install -DmXXX` where `XXX` is the relevant permission code.

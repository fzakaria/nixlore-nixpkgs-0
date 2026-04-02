From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qgis: 3.44.7 -> 4.0.0
Date: Thu, 02 Apr 2026 13:27:10 +0000
Message-ID: <505253.rc3028049624@nixpkgs.nixlore.dev>
In-Reply-To: <505253.patch.23d425708220@nixpkgs.nixlore.dev>
References: <505253@nixpkgs.nixlore.dev> <505253.patch.23d425708220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505253#discussion_r3028049624
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -201,67 +209,140 @@ mkDerivation rec {
> [...]
> +              local qgis_libs=(core gui analysis 3d native app python)
> +              for lib in "''${qgis_libs[@]}"; do
> +                install_name_tool \
> +                  -change "$out/lib/libqgis_$lib.${version}.dylib" \
> +                          "$FRAMEWORKS/libqgis_$lib.${version}.dylib" \
> +                  "$f" 2>/dev/null || true
> +              done
> +

```suggestion
# libqgispython (no underscore, unlike the other qgis libs)
              install_name_tool \
                -change "$out/lib/libqgispython.${version}.dylib" \
                        "$FRAMEWORKS/libqgispython.${version}.dylib" \
                "$f" 2>/dev/null || true

```

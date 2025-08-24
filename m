From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwarf-fortress-packages: DF 51.11 -> DF 52.04; DT 42.1.13 -> DT 42.1.18
Date: Sun, 24 Aug 2025 02:15:08 +0000
Message-ID: <436336.rc2296441046@nixpkgs.nixlore.dev>
In-Reply-To: <436336.patch.072fd2537859@nixpkgs.nixlore.dev>
References: <436336@nixpkgs.nixlore.dev> <436336.patch.072fd2537859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436336#discussion_r2296441046
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
> @@ -120,23 +120,16 @@ stdenv.mkDerivation {
> [...]
> -  # dfhack gets its goodies from the directory above the Dwarf_Fortress
> -  # executable, which leads to stock Dwarf Fortress and not the built
> -  # environment where all the dfhack resources are symlinked to (typically
> -  # ~/.local/share/df_linux). This causes errors like `tweak is not a
> -  # recognized command` to be reported and dfhack to lose some of its
> -  # functionality.
> -  postPatch = ''
> -    sed -i 's@cached_path = path_string.*@cached_path = getenv("DF_DIR");@' library/Process-linux.cpp

This hasn't applied since ancient DF versions that are no longer in nixpkgs.

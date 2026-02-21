From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Don't rely on file extension to identify dynamic libraries
Date: Sat, 21 Feb 2026 20:49:25 +0000
Message-ID: <488112.rc2836606130@nixpkgs.nixlore.dev>
In-Reply-To: <488112.patch.24c57a581ca1@nixpkgs.nixlore.dev>
References: <488112@nixpkgs.nixlore.dev> <488112.patch.24c57a581ca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488112#discussion_r2836606130
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -422,13 +422,20 @@ let
>            # The omni.ja files have to be copied and not symlinked, otherwise tabs crash.
>            # Maybe related to how omni.ja file is mmapped into memory. See:
>            # https://github.com/mozilla/gecko-dev/blob/b1662b447f306e6554647914090d4b73ac8e1664/modules/libjar/nsZipArchive.cpp#L204
> -          #
> -          # The *.dylib files are copied, otherwise some basic functionality, e.g. Crypto API, is broken.
> -          for file in $(find . -name "omni.ja" -o -name "*.dylib"); do
> +          for file in $(find . -name "omni.ja"); do

Maybe a single loop? Something like:

```
find . -type l -print0 |
while IFS= read -r -d '' file; do
  case "$(basename "$file")" in
    omni.ja)
      ;;
    *)
      # Only copy if the symlink resolves to a Mach-O dylib
      otool -l "$file" 2>/dev/null | grep -q 'LC_ID_DYLIB' || continue
      ;;
  esac

  rm "$file"
  cp "${browser}/${appPath}/${file#./}" "$file"
done
```

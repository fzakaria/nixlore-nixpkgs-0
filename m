From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] treewide: use `desktopItems` (plural) instead of `desktopItem`
Date: Sat, 18 Apr 2026 12:52:16 +0000
Message-ID: <511149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511149
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`copyDesktopItems`](https://github.com/NixOS/nixpkgs/blob/12ad31e743833e5321c99fe42a5fa84f0304e40b/pkgs/build-support/setup-hooks/copy-desktop-items.sh#L27) (a hook that produces `.desktop` files) only supports `desktopItems` (plural), but many packages set `desktopItem` (singular) instead. This PR fixes all packages that do that and fixes other things too (a second commit adds `preInstall`/`postInstall`, because without them `copyDesktopItems` does not work)

## Decisions

- Didn't try to figure out how to use hook with FHS envs ([`buildFHSEnv`](https://nixos.org/manual/nixpkgs/unstable/#sec-fhs-environments), [`appimageTools.wrapType2`](https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs-appimageTools))
- The same for packages that use `buildCommand`
- If I removed some desktop item definitions, it is because upstream already provides `.desktop` files (and they are in `$out`)

## Validations done

- Built all packages and manually diffed all `.desktop` files with master
- `desktopItems` without hook: `rg -l desktopItems pkgs | xargs rg --files-without-match copyDesktopItems`
- Hook without `desktopItems`: `rg -l copyDesktopItems pkgs | xargs rg --files-without-match 'desktopItems ='`
- Singular `desktopItem`:
  ```sh
  rg -l 'desktopItem =' pkgs \
    | xargs rg --files-without-match buildFHSEnv \
    | xargs rg --files-without-match appimageTools.wrapType2 \
    | xargs rg --files-without-match buildCommand \
    | xargs rg --files-without-match 'desktopItems ='
  ```
- Hook in the wrong places:
  ```sh
  all=""
  all+=$(
    rg -l copyDesktopItems pkgs \
    | xargs rg -l buildFHSEnv
  )
  all+=$'\n'
  all+=$(
    rg -l copyDesktopItems pkgs \
    | xargs rg -l appimageTools.wrapType2
  )
  all+=$'\n'
  all+=$(
    rg -l copyDesktopItems pkgs \
    | xargs rg -l buildCommand
  )
  echo "$all" | sort -u
  ```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511149
base-commit: 9b33a78eed68d5ef15a7b4d492e7df8c45e2a1ec

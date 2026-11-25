From: "edwin-hao-ai" <edwin-hao-ai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] remotecrab: init at 1.4.5
Date: Wed, 25 Nov 2026 11:26:15 +0000
Message-ID: <592997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592997
X-GitHub-Login: edwin-hao-ai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

New package: **remotecrab 1.4.5**, a macOS app (closed source, DMG) that uses an iPhone or iPad as the Mac's camera, microphone, trackpad and keyboard over the local network, and can also serve the Mac to a browser tab.

- `pkgs/by-name/re/remotecrab/package.nix`, modelled on `pkgs/by-name/ra/raycast/package.nix` (same `undmg` + `stdenvNoCC` shape for a closed-source DMG).
- `license = lib.licenses.unfree`, `platforms = lib.platforms.darwin`, `sourceProvenance = [ lib.sourceTypes.binaryNativeCode ]`.
- Versioned download URL `https://vgoapp.com/downloads/RemoteCrab-1.4.5.dmg`, hash taken from the published file: `sha256-lR0OH/164WJBUOt/phwVhEknGwaUfzkInh/JXAJO4Xc=`.
- No `bin` symlink: the app is a menu bar application with no CLI.

**Caveat I want to be explicit about:** there is no Nix on the machine I prepared this on, so I could not run `nix-build` myself. The derivation follows the Raycast pattern verbatim apart from the URL, hash, name and the missing `bin` symlink, and I am relying on ofBorg's darwin builder to be the check rather than claiming it builds.

Upstream is mine; submitted by the author.

## Things done

- [x] Built on platform(s)
  - [ ] x86_64-linux (n/a)
  - [ ] aarch64-linux (n/a)
  - [ ] x86_64-darwin (not run locally; CI)
  - [ ] aarch64-darwin (not run locally; CI)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (n/a)
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592997
base-commit: 3b75514c8d917f504ae0f251c938e17f04037a4b

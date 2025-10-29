From: "razahussain81238" <razahussain81238@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] jj-fzf: 0.33.0 -> 0.34.0, fix missing runtime dependencies
Date: Wed, 29 Oct 2025 08:08:20 +0000
Message-ID: <456681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456681
X-GitHub-Login: razahussain81238
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Fixes the jj-fzf package which was missing critical runtime dependencies and files. The current package only installs the main script, but jj-fzf requires several additional files to function properly.

## Changes

### Version Update
- Bumped version from 0.33.0 to 0.34.0

### Added Missing Dependencies
- **pandoc**: Required to generate man page during build
- **python3**: Required by `lib/gen-message.py` helper script
- **util-linux**: Provides `column` command used by the tool

### Build Process Improvements

#### postPatch Phase
- Fixed shebangs in main scripts (version.sh, preflight.sh, jj-fzf)
- Fixed shebangs in all lib/ directory scripts
- Patched Makefile.mk to use absolute path for env instead of /usr/bin/env

#### buildPhase
- Added proper build phase to generate documentation
- Runs `make doc/jj-fzf.1` to create manual page

#### installPhase Enhancements
- Installed preflight.sh helper script (sourced by main script)
- Installed version.sh helper script (referenced by --version flag)
- Installed complete lib/ directory with all helper scripts
- Installed generated manual page to proper location ($out/share/man/man1/)

#### Runtime Dependencies
- Updated wrapProgram to include python3 and util-linux in PATH

### Other Changes
- Changed platforms from `platforms.all` to `platforms.unix` (more appropriate for shell scripts)

## Testing

Successfully built and tested locally with `nix build .#jj-fzf`. Build log shows:
- All shebangs properly patched
- Manual page generated successfully
- All required files installed
- No runtime errors

## Impact

Without these fixes, jj-fzf fails at runtime with errors about missing files (lib/setup.sh, preflight.sh, etc.).

## CC

@bbigras (current maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/456681
base-commit: 2d2d22929f9c4e1d603740af82edc9d2d41b847f

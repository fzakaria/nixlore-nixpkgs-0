From: "Incand" <Incand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sforzando: init at 1.982
Date: Sun, 30 Aug 2026 12:44:42 +0000
Message-ID: <558012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558012
X-GitHub-Login: Incand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description

Adds Plogue sforzando, a free SFZ 2.0 compliant SFZ sample player. Ships a standalone binary plus VST3 and CLAP plugins.

The binaries contain hardcoded `dlopen("/opt/Plogue/Aria/libAria.so")` and `access("/usr/bin/zenity", X_OK)` calls that `autoPatchelfHook` cannot fix (string constants vs `DT_NEEDED` entries). The NixOS module creates the required system-level symlinks via `systemd.tmpfiles.rules`.

# Checklist

- [x] Package built on `x86_64-linux`
- [x] `meta.license` set to `unfree`
- [x] `meta.sourceProvenance` set to `binaryNativeCode`
- [x] NixOS module added with `programs.sforzando.enable` and `programs.sforzando.createSymlinks` options
- [x] NixOS test added
- [x] Added myself to `maintainer-list.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558012
base-commit: 6298c3605a195a51da72c27e7bd186dadd3b2572

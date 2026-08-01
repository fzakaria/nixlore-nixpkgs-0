From: "Confused-Engineer" <Confused-Engineer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apps2samsung: init at 2.8.2
Date: Sat, 01 Aug 2026 00:43:52 +0000
Message-ID: <520288.c5148661376@nixpkgs.nixlore.dev>
In-Reply-To: <520288@nixpkgs.nixlore.dev>
References: <520288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520288#issuecomment-5148661376
X-GitHub-Login: Confused-Engineer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

================================================================================
PR #520288: apps2samsung: init at 2.7.1
================================================================================
Author: Confused-Engineer
Branch: Confused-Engineer:init-jellyfin2samsung -> NixOS:master
State: open

Description:
----------------------------------------
Adds [Apps2Samsung](https://github.com/Apps2Samsung/Apps2Samsung), which side-loads applications onto Samsung devices running Tizen OS — Jellyfin, Moonlight, Moonfin, Litefin, the community package catalogue and arbitrary `.wgt` files. It handles device discovery and Samsung developer certificate provisioning, so Tizen Studio or manual sideloading is not needed.

This PR previously proposed the same application under its old name, `jellyfin2samsung`. Upstream has since renamed the project to Apps2Samsung and the attribute follows; the package has also been rewritten rather than just renamed, so it is easier to review as a fresh diff than as an incremental one.

## Packaging notes

Upstream publishes a self-contained .NET single-file build, so this is a binary repackage (`sourceProvenance = [ binaryNativeCode ]`).

**`buildFHSEnv` rather than `autoPatchelfHook`.** At runtime the application downloads the Tizen `sdb` binary from upstream's release assets and executes it. That bin

... (truncated)
----------------------------------------

Files changed (2 files):
  - maintainers/maintainer-list.nix
  - pkgs/by-name/ap/apps2samsung/package.nix
================================================================================

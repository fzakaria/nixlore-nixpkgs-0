From: "mr-bo-jangles" <mr-bo-jangles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] suwayomi-server: 2.1.1867 -> 2.3.2243
Date: Thu, 30 Jul 2026 19:54:46 +0000
Message-ID: <547514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547514
X-GitHub-Login: mr-bo-jangles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested package build via local overlay
- [x] Runtime-tested with `services.suwayomi-server` on NixOS

Changelog: https://github.com/Suwayomi/Suwayomi-Server/releases/tag/v2.3.2243

## Runtime notes

Suwayomi 2.3.x switched WebView handling to JCEF/CEF, so this includes runtime fixes in addition to the version/hash bump:

- provide a patched JCEF/CEF runtime from nixpkgs' `jetbrains.jdk-21` via `passthru.kcefRuntime`
- symlink that runtime into `Tachidesk/bin/kcef` so Suwayomi does not download an unpatched runtime into the state dir
- run under `xvfb-run -a` for headless systemd services because CEF requires X11
- set Java's tmpdir under the service data directory and create the WebUI serve temp directory to avoid `/tmp/Tachidesk` ownership/collision issues

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547514
base-commit: 3f9c8ef5a396fa8310ba690131c4384f9c0954eb

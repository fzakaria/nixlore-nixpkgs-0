From: "cloudglides" <cloudglides@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lookout: init at 0.3.10
Date: Sat, 15 Aug 2026 17:51:10 +0000
Message-ID: <553047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553047
X-GitHub-Login: cloudglides
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Lookout, Hack Club's time-tracking desktop app.

What it does
------------

Looks like a Tauri v2 desktop app (Vite/React frontend, Rust backend) that
takes periodic screenshots so you can review how you spent your day. I use
it as my own time tracker, which is why I wanted it in nixpkgs.

How it's packaged
-----------------

Follows the pattern in doc/hooks/tauri.section.md, same as the cargo-tauri
test app. Uses rustPlatform.buildRustPackage with the cargo-tauri hook and
fetchNpmDeps for the npm workspace.

The app ships a self-updater (tauri-plugin-updater, a frontend poll loop,
and createUpdaterArtifacts). nixpkgs doesn't allow apps to download their
own updates, so the plugin and the updater capability are stripped, and the
frontend hook is stubbed to an idle state. Nothing else is affected.

Tested
------

- nix build succeeds, binary launches and stays running
- nix flake check passes
- 53 unit and integration tests pass (I skipped one doctest because the
  doc comment contains ASCII box-drawing art that the rustdoc lexer
  rejects)
- nixfmt clean

Maintainer
----------

I'm adding myself (cloudglides) as maintainer since I'll be the one
keeping this up to date.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553047
base-commit: a526329a4f2ebe350bc16391401516fc909f2db8

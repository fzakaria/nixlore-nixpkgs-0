From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nih-plug: fix license
Date: Sun, 27 Sep 2026 14:00:22 +0000
Message-ID: <567505.patch.70299233ff2c@nixpkgs.nixlore.dev>
In-Reply-To: <567505@nixpkgs.nixlore.dev>
References: <567505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567505/commits/70299233ff2c0683cdb0f3c84668966a6d3fc37e
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ni/nih-plug/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nih-plug/package.nix b/pkgs/by-name/ni/nih-plug/package.nix
index d01ac38879e8..bbcd26274046 100644
--- a/pkgs/by-name/ni/nih-plug/package.nix
+++ b/pkgs/by-name/ni/nih-plug/package.nix
@@ -158,9 +158,13 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/robbert-vdh/nih-plug/blob/${src.rev}/CHANGELOG.md";
     # The framework crates are ISC. Every plugin in `plugins/` declares
     # `GPL-3.0-or-later` in its `Cargo.toml`, and the produced bundles link
-    # `vst3-sys` which is also GPLv3+. The binaries shipped by this
-    # derivation are therefore GPLv3+.
-    license = lib.licenses.gpl3Plus;
+    # `vst3-sys` which is also GPLv3+.
+    license =
+      with lib.licenses;
+      AND [
+        isc
+        gpl3Plus
+      ];
     maintainers = with lib.maintainers; [ magnetophon ];
     # CI also targets macOS and Windows, but the bundle install layout and
     # required system frameworks differ on Darwin (`CoreFoundation`, `AppKit`,

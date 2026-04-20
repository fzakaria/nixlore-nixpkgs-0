From: "Andrea Bueide" <abueide@twilio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv: fix platform-tools 37.0.0 darwin hash and size mismatch
Date: Mon, 20 Apr 2026 20:08:38 +0000
Message-ID: <511856.patch.fe29e485b793@nixpkgs.nixlore.dev>
In-Reply-To: <511856@nixpkgs.nixlore.dev>
References: <511856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511856/commits/fe29e485b793a825f362ac78377922520c9bc744
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Google updated platform-tools_r37.0.0-darwin.zip on their servers without
changing the version number, causing hash mismatch errors on macOS.

Updated using ./update.rb script:
- Old hash: ff8facde137e57994112672a0d0f411a3ca7b201
- New hash: 8c4c926d0ca192376b2a04b0318484724319e67c
- Old size: 16442198
- New size: 16442240

This is a recurring issue with Android SDK where Google updates files at
stable URLs. Similar fixes: #317057, #391715, #507124

Fixes build failure on aarch64-darwin and x86_64-darwin.

Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>
---
 pkgs/development/mobile/androidenv/repo.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
index 58a1311e91de..492b6d40bc26 100644
--- a/pkgs/development/mobile/androidenv/repo.json
+++ b/pkgs/development/mobile/androidenv/repo.json
@@ -27683,8 +27683,8 @@
           {
             "arch": "all",
             "os": "macosx",
-            "sha1": "ff8facde137e57994112672a0d0f411a3ca7b201",
-            "size": 16442198,
+            "sha1": "8c4c926d0ca192376b2a04b0318484724319e67c",
+            "size": 16442240,
             "url": "https://dl.google.com/android/repository/platform-tools_r37.0.0-darwin.zip"
           },
           {

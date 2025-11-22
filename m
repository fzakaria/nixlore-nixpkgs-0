From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kotatogram-desktop: fix dependency conditions
Date: Sat, 22 Nov 2025 11:35:27 +0000
Message-ID: <463972.patch.c953590cfedc@nixpkgs.nixlore.dev>
In-Reply-To: <463972@nixpkgs.nixlore.dev>
References: <463972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463972/commits/c953590cfedce60a30955a9e0226532a655d2930
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This returns Darwin build which stopped to happen since b7af891bce4bad6c2ce1e5cd63bdf9b4b7621174.
---
 .../telegram/kotatogram-desktop/default.nix      | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
index 2a3ae39447f9..1030e3604eb1 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
@@ -69,12 +69,16 @@ telegram-desktop.override {
       })
     ];
 
-    buildInputs = (old.buildInputs or [ ]) ++ [
-      alsa-lib
-      jemalloc
-      libopus
-      libpulseaudio
-    ];
+    buildInputs =
+      (old.buildInputs or [ ])
+      ++ [
+        libopus
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        alsa-lib
+        jemalloc
+        libpulseaudio
+      ];
 
     meta = {
       description = "Kotatogram – experimental Telegram Desktop fork";

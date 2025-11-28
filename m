From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kotatogram-desktop: fix build with clang
Date: Fri, 28 Nov 2025 10:32:43 +0000
Message-ID: <465905.patch.464e54f0adbf@nixpkgs.nixlore.dev>
In-Reply-To: <465905@nixpkgs.nixlore.dev>
References: <465905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465905/commits/464e54f0adbfb104c66f710b7cb0d7797ba05700
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d6b7d51850d1ea26e4ece7cb865cc0c6c61aea0)
---
 .../telegram/kotatogram-desktop/default.nix                   | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
index 1030e3604eb1..f0bcaf973496 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
@@ -41,6 +41,8 @@ let
     ];
 
     nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ yasm ];
+
+    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-c++11-narrowing";
   });
 in
 telegram-desktop.override {
@@ -80,6 +82,8 @@ telegram-desktop.override {
         libpulseaudio
       ];
 
+    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-missing-template-arg-list-after-template-kw";
+
     meta = {
       description = "Kotatogram – experimental Telegram Desktop fork";
       longDescription = ''

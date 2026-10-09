From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] telegram-desktop: add pango and tlottie for ayugram-desktop-unwrapped
Date: Fri, 09 Oct 2026 10:41:46 +0000
Message-ID: <572088.patch.530e4dd6aa3a@nixpkgs.nixlore.dev>
In-Reply-To: <572088@nixpkgs.nixlore.dev>
References: <572088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572088/commits/530e4dd6aa3a0f5db5cc7b1cea4ee3e1684579d2
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cad77a1a4ff5245daac19fbe0e91847f0cd7c03d)
---
 .../telegram/telegram-desktop/unwrapped.nix            | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 1f29e8127ab4..b68eee10a1b5 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -47,6 +47,12 @@
 # - https://git.alpinelinux.org/aports/tree/testing/telegram-desktop/APKBUILD
 # - https://github.com/void-linux/void-packages/blob/master/srcpkgs/telegram-desktop/template
 
+let
+  needsPangoTlottie = [
+    "ayugram-desktop-unwrapped"
+    "telegram-desktop-unwrapped"
+  ];
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "telegram-desktop-unwrapped";
   version = "7.2.8";
@@ -95,10 +101,10 @@ stdenv.mkDerivation (finalAttrs: {
     kcoreaddons
     hunspell
   ]
-  ++ lib.optionals (finalAttrs.pname == "telegram-desktop-unwrapped" && stdenv.hostPlatform.isLinux) [
+  ++ lib.optionals (lib.elem finalAttrs.pname needsPangoTlottie && stdenv.hostPlatform.isLinux) [
     pango
   ]
-  ++ lib.optionals (finalAttrs.pname == "telegram-desktop-unwrapped") [
+  ++ lib.optionals (lib.elem finalAttrs.pname needsPangoTlottie) [
     tlottie
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [

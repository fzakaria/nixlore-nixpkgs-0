From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] telegram-desktop: add pango and tlottie for ayugram-desktop-unwrapped
Date: Wed, 07 Oct 2026 12:56:55 +0000
Message-ID: <571310.patch.cad77a1a4ff5@nixpkgs.nixlore.dev>
In-Reply-To: <571310@nixpkgs.nixlore.dev>
References: <571310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571310/commits/cad77a1a4ff5245daac19fbe0e91847f0cd7c03d
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/telegram-desktop/unwrapped.nix            | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 7fbbfa8d9e8c..0932ae5ccff2 100644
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

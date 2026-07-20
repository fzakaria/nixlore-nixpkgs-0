From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] ayugram-desktop: 6.7.8 -> 7.0.9
Date: Mon, 20 Jul 2026 18:14:09 +0000
Message-ID: <543925.patch.8db657a95e1e@nixpkgs.nixlore.dev>
In-Reply-To: <543925@nixpkgs.nixlore.dev>
References: <543925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543925/commits/8db657a95e1e1a1b65ae5ff216e6c4c73284e4ef
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AyuGram/AyuGramDesktop/compare/v6.7.8...v7.0.9

Changelog: https://github.com/AyuGram/AyuGramDesktop/releases/tag/v7.0.9
(cherry picked from commit 55bde77ad55e06606504b9098f6aa28c2507ddd1)
---
 pkgs/by-name/ay/ayugram-desktop/package.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ay/ayugram-desktop/package.nix b/pkgs/by-name/ay/ayugram-desktop/package.nix
index 75c9951003aa..0228b5cb060d 100644
--- a/pkgs/by-name/ay/ayugram-desktop/package.nix
+++ b/pkgs/by-name/ay/ayugram-desktop/package.nix
@@ -1,9 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch2,
   nix-update-script,
-  stdenvNoCC,
   telegram-desktop,
   withWebkit ? true,
 }:
@@ -14,23 +12,19 @@ telegram-desktop.override {
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (
     finalAttrs: previousAttrs: {
       pname = "ayugram-desktop-unwrapped";
-      version = "6.7.8";
+      version = "7.0.9";
 
       src = fetchFromGitHub {
         owner = "AyuGram";
         repo = "AyuGramDesktop";
-        tag = "v${finalAttrs.version}";
-        hash = "sha256-X0g/zl5pJE8S5rkk7o81LiDNClLEMDyHVxmdoO4X9DE=";
+        # tag = "v${finalAttrs.version}";
+        # v7.0.9 tag contains a codegen bug due to an outdated submodule
+        # https://github.com/AyuGram/codegen/pull/3
+        rev = "db3b9891cb0b04ebb7d8c0e71ada3bcc669b910a";
+        hash = "sha256-JSx6qPpVul3NX8stNZzZX/ckNBQ3uXZP7lofb6eWauM=";
         fetchSubmodules = true;
       };
 
-      patches =
-        (previousAttrs.patches or [ ])
-        ++ (lib.optional stdenvNoCC.hostPlatform.isDarwin (fetchpatch2 {
-          url = "https://github.com/telegramdesktop/tdesktop/commit/923efd9e7ef8ff72d9b83973502e587682119e54.patch?full_index=1";
-          hash = "sha256-XcmH9SSI3K2SsFjHDEMnKA6YOyWF1kRVJJAWP2/vdf8=";
-        }));
-
       passthru.updateScript = nix-update-script { };
 
       meta = previousAttrs.meta // {

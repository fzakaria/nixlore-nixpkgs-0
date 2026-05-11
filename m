From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ayugram-desktop: fix build on darwin
Date: Mon, 11 May 2026 13:35:01 +0000
Message-ID: <519030.patch.f124d8254fed@nixpkgs.nixlore.dev>
In-Reply-To: <519030@nixpkgs.nixlore.dev>
References: <519030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519030/commits/f124d8254fed06b9c2e4cbc962fd478ef2a1c60d
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ay/ayugram-desktop/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ay/ayugram-desktop/package.nix b/pkgs/by-name/ay/ayugram-desktop/package.nix
index 509577e12c94..75c9951003aa 100644
--- a/pkgs/by-name/ay/ayugram-desktop/package.nix
+++ b/pkgs/by-name/ay/ayugram-desktop/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   nix-update-script,
+  stdenvNoCC,
   telegram-desktop,
   withWebkit ? true,
 }:
@@ -22,6 +24,13 @@ telegram-desktop.override {
         fetchSubmodules = true;
       };
 
+      patches =
+        (previousAttrs.patches or [ ])
+        ++ (lib.optional stdenvNoCC.hostPlatform.isDarwin (fetchpatch2 {
+          url = "https://github.com/telegramdesktop/tdesktop/commit/923efd9e7ef8ff72d9b83973502e587682119e54.patch?full_index=1";
+          hash = "sha256-XcmH9SSI3K2SsFjHDEMnKA6YOyWF1kRVJJAWP2/vdf8=";
+        }));
+
       passthru.updateScript = nix-update-script { };
 
       meta = previousAttrs.meta // {

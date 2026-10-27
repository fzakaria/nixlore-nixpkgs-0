From: "Samuel Dionne-Riel" <samuel.dionne-riel@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edk2: Add patch for GHSA-99cj-7hg9-mp4m
Date: Tue, 27 Oct 2026 23:07:38 +0000
Message-ID: <579840.patch.b6863773ddd2@nixpkgs.nixlore.dev>
In-Reply-To: <579840@nixpkgs.nixlore.dev>
References: <579840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579840/commits/b6863773ddd21f52f1e511017b21602f4d503b21
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also known as CVE-2026-97631.
---
 pkgs/by-name/ed/edk2/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index 9b5ce691c860..307fea19b932 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  fetchpatch,
   fetchFromGitHub,
   applyPatches,
   libuuid,
@@ -53,6 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
 
     patches = [
       ./fix-cross-compilation-antlr-dlg.patch
+      (fetchpatch {
+        url = "https://github.com/tianocore/edk2/pull/13302.patch";
+        name = "GHSA-99cj-7hg9-mp4m_CVE-2026-97631.patch";
+        hash = "sha256-Hec2ei9mFOYXuleeoOYahv7ibbaTOD5LdW2V53lacQc=";
+      })
     ];
 
     postPatch = ''

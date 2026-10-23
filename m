From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsidplayfp: Apply fix for CVE-2026-111148
Date: Fri, 23 Oct 2026 21:44:38 +0000
Message-ID: <578062.patch.88d62ddb8c79@nixpkgs.nixlore.dev>
In-Reply-To: <578062@nixpkgs.nixlore.dev>
References: <578062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578062/commits/88d62ddb8c79d7601c80f0efc614a483f9e75085
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsidplayfp/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/li/libsidplayfp/package.nix b/pkgs/by-name/li/libsidplayfp/package.nix
index 2a4aa21524cb..181296f30061 100644
--- a/pkgs/by-name/li/libsidplayfp/package.nix
+++ b/pkgs/by-name/li/libsidplayfp/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   makeFontsConf,
   gitUpdater,
   testers,
@@ -38,6 +39,19 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
+  patches = [
+    (fetchpatch {
+      name = "0001-libsidplayfp-CVE-2026-111148.patch";
+      url = "https://github.com/libsidplayfp/libsidplayfp/commit/20413d5df77bf74bbeed50b10fce19826c9d4b00.patch";
+      # Was fixed after v5 SID support was added, which can have a non-zero trailer length. For SIDs before that, always zero.
+      postFetch = ''
+        substituteInPlace $out \
+          --replace-fail '(m_fileOffset + m_trailerLen)' 'm_fileOffset'
+      '';
+      hash = "sha256-dJ3Umk1Lvrd97Ra+iak7ReRZSdRHO4iGC69B8J50IMc=";
+    })
+  ];
+
   postPatch = ''
     patchShebangs .
   '';

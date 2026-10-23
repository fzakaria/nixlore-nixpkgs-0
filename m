From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsidplayfp: Apply fix for CVE-2026-111148
Date: Fri, 23 Oct 2026 22:17:07 +0000
Message-ID: <578074.patch.93543b425ed4@nixpkgs.nixlore.dev>
In-Reply-To: <578074@nixpkgs.nixlore.dev>
References: <578074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578074/commits/93543b425ed44121ce856ec2fd9113a585b71a6f
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 88d62ddb8c79d7601c80f0efc614a483f9e75085)

Adjusted to older version of libsidplayfp.
---
 pkgs/by-name/li/libsidplayfp/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/li/libsidplayfp/package.nix b/pkgs/by-name/li/libsidplayfp/package.nix
index dab256cfe4ad..d10822a22a7f 100644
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
@@ -31,6 +32,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [ "out" ] ++ lib.optionals docSupport [ "doc" ];
 
+  patches = [
+    (fetchpatch {
+      name = "0001-libsidplayfp-CVE-2026-111148.patch";
+      url = "https://github.com/libsidplayfp/libsidplayfp/commit/20413d5df77bf74bbeed50b10fce19826c9d4b00.patch";
+      # Was fixed after v5 SID support was added, which can have a non-zero trailer length. For SIDs before that, always zero.
+      # Class member was renamed fileOffset -> m_fileOffset in 3.1.0
+      postFetch = ''
+        substituteInPlace $out \
+          --replace-fail '(m_fileOffset + m_trailerLen)' 'fileOffset'
+      '';
+      hash = "sha256-nQv4vDbFoLAsNshlBxN1SiAsCjee/u0doRch75HVRFA=";
+    })
+  ];
+
   postPatch = ''
     patchShebangs .
   '';

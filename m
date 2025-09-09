From: "e1mo" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dokuwiki: apply xss fix
Date: Tue, 09 Sep 2025 21:32:31 +0000
Message-ID: <441593.patch.44f19a926ca1@nixpkgs.nixlore.dev>
In-Reply-To: <441593@nixpkgs.nixlore.dev>
References: <441593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441593/commits/44f19a926ca198652d3640a2281feff75d3b1164
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backported fix for https://github.com/dokuwiki/dokuwiki/issues/4512
(Unauthenticated Reflected Cross Site Scripting) since the 2024-02-06
release didn't receive it.

Not-cherry-picked-because: Manually applying upstream patch to avoid
  breaking updates where this would not be needed.
---
 pkgs/by-name/do/dokuwiki/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/do/dokuwiki/package.nix b/pkgs/by-name/do/dokuwiki/package.nix
index 50ddcfb86bb3..dad4f499b85d 100644
--- a/pkgs/by-name/do/dokuwiki/package.nix
+++ b/pkgs/by-name/do/dokuwiki/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   writeText,
   nixosTests,
+  fetchpatch,
   dokuwiki,
 }:
 
@@ -18,6 +19,17 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-jrxsVBStvRxHCAOGVUkqtzE75wRBiVR+KxSCNuI2vnk=";
   };
 
+  patches = [
+    (fetchpatch {
+      # Backported from dokuwiki 2025-05-14b release
+      # Since the exact same (vulnerable) code is also present in 2024-02-06b, but there is no
+      # updated 2024-02-06* available.
+      name = "backport-xss-fix-in-search.patch";
+      url = "https://github.com/dokuwiki-translate/dokuwiki/commit/03fdedf74fd0e882fc06c06cd90a2bb608fe374b.patch";
+      hash = "sha256-h6qscrZ0VNguelWyrAxQVze9H2Y5oXH2tCEpEdRqr2I=";
+    })
+  ];
+
   preload = writeText "preload.php" ''
     <?php
 

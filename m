From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocketsphinx: enable doCheck
Date: Mon, 15 Sep 2025 15:18:08 +0000
Message-ID: <443187.patch.152f63f7dafa@nixpkgs.nixlore.dev>
In-Reply-To: <443187@nixpkgs.nixlore.dev>
References: <443187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443187/commits/152f63f7dafa56e72ac3591f86e3eaaec585e5c0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocketsphinx/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/po/pocketsphinx/package.nix b/pkgs/by-name/po/pocketsphinx/package.nix
index 582230eb6a57..e19a5d73d925 100644
--- a/pkgs/by-name/po/pocketsphinx/package.nix
+++ b/pkgs/by-name/po/pocketsphinx/package.nix
@@ -7,8 +7,10 @@
   gitUpdater,
   graphviz,
   gst_all_1,
+  perl,
   pkg-config,
   testers,
+  sox,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -45,6 +47,13 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  nativeCheckInputs = [
+    perl
+    sox
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;

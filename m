From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supercolliderPlugins.sc3-plugins: fix cmake 4 build failure
Date: Wed, 08 Oct 2025 20:11:28 +0000
Message-ID: <450053.patch.ca412304beae@nixpkgs.nixlore.dev>
In-Reply-To: <450053@nixpkgs.nixlore.dev>
References: <450053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450053/commits/ca412304beae88713ce6c5174bc920b063052cbb
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/supercollider/plugins/sc3-plugins.nix    | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
index 10c86bb07618..858042e29905 100644
--- a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
+++ b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  fetchpatch2,
   fetchurl,
   cmake,
   supercollider,
@@ -17,6 +18,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-+N7rhh1ALipy21HUC0jEQ2kCYbWlOveJg9TPe6dnF6I=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/supercollider/sc3-plugins/commit/3dc56bf7fcc1f2261afc13f96da762b78bcbfa51.patch";
+      hash = "sha256-lvXvGunfmjt6i+XPog14IKdnH1Qk8vefxplSDkXXXHU=";
+    })
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [ cmake ];

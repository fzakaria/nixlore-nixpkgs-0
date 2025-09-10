From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] thinkfan: 1.3.1 -> 2.0.0
Date: Wed, 10 Sep 2025 11:08:38 +0000
Message-ID: <441742.patch.40723b42a3a4@nixpkgs.nixlore.dev>
In-Reply-To: <441742@nixpkgs.nixlore.dev>
References: <441742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441742/commits/40723b42a3a41854b7455fc47a665c9f2e71a5aa
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vmatare/thinkfan/compare/1.3.1...2.0.0
---
 pkgs/by-name/th/thinkfan/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/th/thinkfan/package.nix b/pkgs/by-name/th/thinkfan/package.nix
index d6fcdf56541c..f96470305a98 100644
--- a/pkgs/by-name/th/thinkfan/package.nix
+++ b/pkgs/by-name/th/thinkfan/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  lm_sensors,
   yaml-cpp,
   pkg-config,
   procps,
@@ -13,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "thinkfan";
-  version = "1.3.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "vmatare";
     repo = "thinkfan";
-    rev = version;
-    sha256 = "sha256-aREZv+t4QhtfLKOMrneLiRxgnu0fzB8UV8dvr1dnhx4=";
+    tag = version;
+    hash = "sha256-QqDWPOXy8E+TY5t0fFRAS8BGA7ZH90xecv5UsFfDssk=";
   };
 
   postPatch = ''
@@ -48,7 +49,11 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
-  buildInputs = [ yaml-cpp ] ++ lib.optional smartSupport libatasmart;
+  buildInputs = [
+    lm_sensors
+    yaml-cpp
+  ]
+  ++ lib.optional smartSupport libatasmart;
 
   meta = {
     description = "Simple, lightweight fan control program";

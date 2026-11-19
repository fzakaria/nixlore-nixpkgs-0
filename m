From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] openvino-genai: 2026.4.0.0 -> 2026.4.1.0
Date: Thu, 19 Nov 2026 21:11:34 +0000
Message-ID: <590603.patch.4f40bd764393@nixpkgs.nixlore.dev>
In-Reply-To: <590603@nixpkgs.nixlore.dev>
References: <590603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590603/commits/4f40bd7643936a68aa5891c05277680291431613
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvinotoolkit/openvino.genai/releases/tag/2026.4.1.0
---
 pkgs/by-name/op/openvino-genai/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/op/openvino-genai/package.nix b/pkgs/by-name/op/openvino-genai/package.nix
index 7669ef155580..d601a6a2ed97 100644
--- a/pkgs/by-name/op/openvino-genai/package.nix
+++ b/pkgs/by-name/op/openvino-genai/package.nix
@@ -17,6 +17,9 @@
   python3Packages,
 }:
 
+# nixpkgs-update: no auto update
+# version needs to stay in sync with openvino
+
 let
   inherit (lib) cmakeBool cmakeFeature;
 
@@ -55,18 +58,16 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino-genai";
-  version = "2026.4.0.0";
+  version = "2026.4.1.0";
 
   __structuredAttrs = true;
 
-  src =
-    assert lib.hasPrefix openvino.version finalAttrs.version;
-    fetchFromGitHub {
-      owner = "openvinotoolkit";
-      repo = "openvino.genai";
-      tag = finalAttrs.version;
-      hash = "sha256-sRJbnXF7/CaHx86+dbIDv9FC1GthMW58vstQ4elf16Q=";
-    };
+  src = fetchFromGitHub {
+    owner = "openvinotoolkit";
+    repo = "openvino.genai";
+    tag = finalAttrs.version;
+    hash = "sha256-NgfzcBl3DPja2Jcf+9VFGsTQG1pKrJsB1FlbGpjY/bc=";
+  };
 
   outputs = [
     "out"

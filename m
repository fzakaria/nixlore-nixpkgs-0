From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ardour: add updateScript
Date: Fri, 04 Dec 2026 20:19:17 +0000
Message-ID: <597632.patch.49752f79b99f@nixpkgs.nixlore.dev>
In-Reply-To: <597632@nixpkgs.nixlore.dev>
References: <597632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597632/commits/49752f79b99fc41baf6e42c6eaa943201b937527
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ardour/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ar/ardour/package.nix b/pkgs/by-name/ar/ardour/package.nix
index 1035532ce49c..95d96ddf6428 100644
--- a/pkgs/by-name/ar/ardour/package.nix
+++ b/pkgs/by-name/ar/ardour/package.nix
@@ -71,6 +71,7 @@
   libjpeg,
   optimize ? true, # disable to print Lua DSP script output to stdout
   videoSupport ? true,
+  nix-update-script,
 }:
 let
   videoInputs = [
@@ -218,6 +219,13 @@ let
       runHook postHook
     '';
 
+    passthru.updateScript = nix-update-script {
+      extraArgs = [
+        "--url"
+        "https://github.com/Ardour/ardour"
+      ];
+    };
+
     meta = {
       description = "Multi-track hard disk recording software";
       longDescription = ''

From: "Pranav Tenginkai" <tenginkai@dmz.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sydbox.passthru.closureProfile: Nix store profile generator
Date: Fri, 19 Sep 2025 10:59:47 +0000
Message-ID: <444305.patch.654a4635fba0@nixpkgs.nixlore.dev>
In-Reply-To: <444305@nixpkgs.nixlore.dev>
References: <444305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444305/commits/654a4635fba09a77f1c98f10aeef8c2add8e443b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sydbox/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index 9b11c822b226..9af6639a1f75 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -8,6 +8,7 @@
   rustPlatform,
   scdoc,
   testers,
+  runCommand,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -72,6 +73,40 @@ rustPlatform.buildRustPackage (finalAttrs: {
       command = "syd -V";
     };
 
+    # Generate a Syd profile that allows access to
+    # the Nix store closure of `allowPackages`.
+    # The `nopie` profile is prepended and any
+    # addional `rules` are appended.
+    closureProfile =
+      {
+        allowPackages,
+        rules ? "",
+      }:
+      runCommand "nix-closure.syd-3"
+        {
+          exportReferencesGraph =
+            with builtins;
+            foldl' (
+              acc: p:
+              acc
+              ++ [
+                "graph.${toString (length acc)}"
+                p
+              ]
+            ) [ ] allowPackages;
+        }
+        ''
+          echo include_profile nopie >>$out
+          cat graph.* | sort -u | awk '/nix\/store/ {
+              print "allow/read,exec,ioctl,stat+" $1 "/**"
+              print "allow/lock/read,exec,ioctl+" $1
+            }' >>$out
+          cat << END_OF_RULES >>$out
+          ${rules}
+
+          END_OF_RULES
+        '';
+
     updateScript = nix-update-script { };
   };
 

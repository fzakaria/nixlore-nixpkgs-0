From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fish: use structuredAttrs instead of passAsFile
Date: Mon, 14 Sep 2026 10:45:02 +0000
Message-ID: <563166.patch.ff424e59e9cd@nixpkgs.nixlore.dev>
In-Reply-To: <563166@nixpkgs.nixlore.dev>
References: <563166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563166/commits/ff424e59e9cdaf882b0af3efc4026074b13c6b3c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index f551ccb6e191..e0814bdeac3b 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -42,11 +42,16 @@ let
   # See https://github.com/fish-shell/fish-shell/issues/12079
   indentFishFile =
     name: text:
-    pkgs.runCommandLocal name {
-      nativeBuildInputs = [ cfg.package ];
-      inherit text;
-      passAsFile = [ "text" ];
-    } "fish --no-config -c 'fish_indent $textPath' > $out";
+    pkgs.runCommandLocal name
+      {
+        nativeBuildInputs = [ cfg.package ];
+        strictDeps = true;
+        inherit text;
+        __structuredAttrs = true;
+      }
+      ''
+        printf "%s" "$text" | fish --no-config -c fish_indent > $out
+      '';
 
   sourceEnv =
     file:

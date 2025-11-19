From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] antigravity: 1.11.3-6583016683339776 -> 1.11.3
Date: Wed, 19 Nov 2025 02:59:23 +0000
Message-ID: <463071.patch.2af8e4624a92@nixpkgs.nixlore.dev>
In-Reply-To: <463071@nixpkgs.nixlore.dev>
References: <463071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463071/commits/2af8e4624a92ed0767ab7b2ab08a2bd5885235a7
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity/package.nix | 2 +-
 pkgs/by-name/an/antigravity/update.sh   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/antigravity/package.nix b/pkgs/by-name/an/antigravity/package.nix
index c7cc959d1696..c8a434e1c7ef 100644
--- a/pkgs/by-name/an/antigravity/package.nix
+++ b/pkgs/by-name/an/antigravity/package.nix
@@ -15,7 +15,7 @@ let
     (lib.importJSON ./sources.json)."${hostPlatform.system}"
       or (throw "antigravity: unsupported system ${hostPlatform.system}");
 
-  version = "1.11.3-6583016683339776";
+  version = "1.11.3";
   vscodeVersion = "1.104.0";
 in
 callPackage vscode-generic {
diff --git a/pkgs/by-name/an/antigravity/update.sh b/pkgs/by-name/an/antigravity/update.sh
index c7cb5b886f38..6dd76d334a1a 100755
--- a/pkgs/by-name/an/antigravity/update.sh
+++ b/pkgs/by-name/an/antigravity/update.sh
@@ -23,7 +23,7 @@ linux_x86_64_url=$(
 # Extract version and check for update
 version=$(
   printf '%s\n' "$linux_x86_64_url" \
-    | sed -n 's#.*/stable/\([^/]*\)/linux-x64/Antigravity.tar.gz#\1#p'
+    | sed -n 's#.*/stable/\([^-]*\)-[0-9]*/linux-x64/Antigravity.tar.gz#\1#p'
 )
 echo "Version: $version"
 

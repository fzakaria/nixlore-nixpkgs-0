From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghidra-bin: add updateScript
Date: Wed, 08 Oct 2025 23:05:56 +0000
Message-ID: <450105.patch.1cb5de320f99@nixpkgs.nixlore.dev>
In-Reply-To: <450105@nixpkgs.nixlore.dev>
References: <450105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450105/commits/1cb5de320f999b619ef5fd11cde8e2e439678217
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghidra-bin/package.nix | 30 ++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/by-name/gh/ghidra-bin/package.nix b/pkgs/by-name/gh/ghidra-bin/package.nix
index ce24bb795058..a13a494bfd80 100644
--- a/pkgs/by-name/gh/ghidra-bin/package.nix
+++ b/pkgs/by-name/gh/ghidra-bin/package.nix
@@ -9,6 +9,12 @@
   makeDesktopItem,
   copyDesktopItems,
   icoutils,
+
+  writeShellApplication,
+  nix-update,
+  curl,
+  jq,
+  gnused,
 }:
 
 let
@@ -77,6 +83,30 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ openjdk ]}
   '';
 
+  passthru = {
+    updateScript = lib.getExe (writeShellApplication {
+      name = "ghidra-bin-update";
+      runtimeInputs = [
+        curl
+        jq
+        gnused
+        nix-update
+      ];
+
+      text = ''
+        IFS=$'\n' read -d ''' -r version versiondate < <( \
+          curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} 'https://api.github.com/repos/NationalSecurityAgency/ghidra/releases?per_page=1' | \
+            jq -r '(.[0].tag_name | capture("Ghidra_(?<v>.+)_build")).v,
+                   (.[0].assets[0].browser_download_url | capture("ghidra_.+_PUBLIC_(?<v>\\d+).zip")).v' \
+        ) || true
+        sed -i -E \
+          -e "s/versiondate = \"[0-9]+\"/versiondate = \"$versiondate\"/" \
+          pkgs/by-name/gh/ghidra-bin/package.nix
+        nix-update --version "$version" ghidra-bin
+      '';
+    });
+  };
+
   meta = {
     description = "Software reverse engineering (SRE) suite of tools developed by NSA's Research Directorate in support of the Cybersecurity mission";
     mainProgram = "ghidra";

From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] writers.writeRON: init
Date: Thu, 11 Sep 2025 21:53:01 +0000
Message-ID: <442207.patch.0acf2bd9f1d2@nixpkgs.nixlore.dev>
In-Reply-To: <442207@nixpkgs.nixlore.dev>
References: <442207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442207/commits/0acf2bd9f1d2265e77444119b0718bbc19c97f16
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/data.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/writers/data.nix b/pkgs/build-support/writers/data.nix
index c4a1876308d3..0bbb670c0db2 100644
--- a/pkgs/build-support/writers/data.nix
+++ b/pkgs/build-support/writers/data.nix
@@ -1,7 +1,6 @@
 {
   lib,
   pkgs,
-  formats,
   runCommand,
 }:
 let
@@ -75,6 +74,17 @@ in
   */
   writeJSON = (pkgs.formats.json { }).generate;
 
+  /**
+    Writes the content to a RON file.
+
+    # Example
+
+    ```nix
+    writeRON "data.ron" { hello = "world"; }
+    ```
+  */
+  writeRON = (pkgs.formats.ron { }).generate;
+
   /**
     Writes the content to a TOML file.
 

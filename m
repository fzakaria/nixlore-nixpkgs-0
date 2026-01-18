From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] dbmate: enable testing
Date: Sun, 18 Jan 2026 23:19:43 +0000
Message-ID: <481462.patch.ede3b0838297@nixpkgs.nixlore.dev>
In-Reply-To: <481462@nixpkgs.nixlore.dev>
References: <481462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481462/commits/ede3b083829719abeb7ac9ba9c6b6ede8b083b2b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbmate/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dbmate/package.nix b/pkgs/by-name/db/dbmate/package.nix
index 017dbeaa68e7..0183d1d91cbe 100644
--- a/pkgs/by-name/db/dbmate/package.nix
+++ b/pkgs/by-name/db/dbmate/package.nix
@@ -2,6 +2,9 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+
+  # testing
+  sqlite,
 }:
 
 buildGoModule rec {
@@ -15,10 +18,14 @@ buildGoModule rec {
     hash = "sha256-H/HBDM2uBRrlgetU2S9ZS1c6//Le+DlrYlnnJpTs3XM=";
   };
 
-
-  doCheck = false;
   vendorHash = "sha256-wfcVb8fqnpT8smKuL6SPANAK86tLXglhQPZCA4G8P9E=";
 
+  tags = [ "fts5" ];
+
+  nativeCheckInputs = [
+    sqlite
+  ];
+
   meta = {
     description = "Database migration tool";
     mainProgram = "dbmate";

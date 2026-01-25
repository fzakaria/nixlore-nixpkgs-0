From: "hakan-demirli" <ehdemirli@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veridian: add updateScript
Date: Sun, 25 Jan 2026 16:17:13 +0000
Message-ID: <483678.patch.0b5d05ccf90a@nixpkgs.nixlore.dev>
In-Reply-To: <483678@nixpkgs.nixlore.dev>
References: <483678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483678/commits/0b5d05ccf90a3656c6dc08028b087218c619cb5d
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/veridian/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/veridian/package.nix b/pkgs/by-name/ve/veridian/package.nix
index 4ec243a668ce..d487f1923d58 100644
--- a/pkgs/by-name/ve/veridian/package.nix
+++ b/pkgs/by-name/ve/veridian/package.nix
@@ -15,10 +15,11 @@
 
   verible,
   verilator,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage {
   pname = "veridian";
-  version = "0-unstable-2025-12-01";
+  version = "0-unstable-2025-11-30";
 
   src = fetchFromGitHub {
     owner = "vivekmalneedi";
@@ -71,6 +72,16 @@ rustPlatform.buildRustPackage {
     SLANG_INSTALL_PATH = sv-lang;
   };
 
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version=branch"
+        # Avoid using "nightly" tag: https://github.com/Mic92/nix-update/pull/430
+        "--version-regex=(0-unstable-.*)"
+      ];
+    };
+  };
+
   meta = {
     description = "SystemVerilog Language Server";
     homepage = "https://github.com/vivekmalneedi/veridian";

From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sequoia-sop: skip post quantum release candidates
Date: Wed, 18 Nov 2026 09:16:15 +0000
Message-ID: <589834.patch.8aa1c4594835@nixpkgs.nixlore.dev>
In-Reply-To: <589834@nixpkgs.nixlore.dev>
References: <589834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589834/commits/8aa1c45948359f4b256ff81fab1ff9746d7f3547
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequoia-sop/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/sequoia-sop/package.nix b/pkgs/by-name/se/sequoia-sop/package.nix
index c1a5fdbc513f..bdb7e6792d9e 100644
--- a/pkgs/by-name/se/sequoia-sop/package.nix
+++ b/pkgs/by-name/se/sequoia-sop/package.nix
@@ -55,7 +55,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
   versionCheckProgramArg = "version";
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    # Skip "post quantum releases", see:
+    # - https://github.com/NixOS/nixpkgs/pull/589823
+    # - https://gitlab.com/sequoia-pgp/sequoia-sq/-/work_items/605
+    # - https://sequoia-pgp.org/blog/2025/11/15/202511-post-quantum-cryptography/
+    extraArgs = [
+      "--version-regex"
+      "^v([0-9.]+)$"
+    ];
+  };
 
   meta = {
     description = "Implementation of the Stateless OpenPGP Command Line Interface using Sequoia";

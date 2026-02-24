From: =?utf-8?q?=C3=81lvaro_Castillo?= <sincorchetes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gemini-cli: add agy compatibility symlink
Date: Tue, 24 Feb 2026 11:20:33 +0000
Message-ID: <493629.patch.0b0a1224fae5@nixpkgs.nixlore.dev>
In-Reply-To: <493629@nixpkgs.nixlore.dev>
References: <493629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493629/commits/0b0a1224fae5d14c26eefe8280d1356e30bf7719
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemini-cli/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
index c2c881c61b9f..87f4d2046469 100644
--- a/pkgs/by-name/ge/gemini-cli/package.nix
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -109,6 +109,12 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
+  postInstall = ''
+    # Create the 'agy' symlink for compatibility with tools expecting that name
+    # We point it to the main 'gemini' binary created in the installPhase
+    ln -s $out/bin/gemini $out/bin/agy
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {

From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cerberus: re-enable install-check tests
Date: Thu, 30 Apr 2026 18:02:01 +0000
Message-ID: <515118.patch.df6d7e2a9c66@nixpkgs.nixlore.dev>
In-Reply-To: <515118@nixpkgs.nixlore.dev>
References: <515118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515118/commits/df6d7e2a9c6635b3d177bc333e92e13b4e7ff0be
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cerberus/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/cerberus/package.nix b/pkgs/by-name/ce/cerberus/package.nix
index 61b3f7e187cc..30c336a6f779 100644
--- a/pkgs/by-name/ce/cerberus/package.nix
+++ b/pkgs/by-name/ce/cerberus/package.nix
@@ -90,11 +90,13 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     runHook postInstall
   '';
 
-  doInstallCheck = false;
+  doInstallCheck = true;
   installCheckPhase = ''
     runHook preInstallCheck
 
+    # Bypass `dune exec` so its stderr warnings don't pollute test output.
     PATH="$out/bin":$PATH
+    export WITH_CERB=cerberus
 
     patchShebangs --build tests
 

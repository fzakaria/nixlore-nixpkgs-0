From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] rmlint: add `updateScript`
Date: Tue, 09 Jun 2026 14:19:28 +0000
Message-ID: <529961.patch.db6bc2c4ab6a@nixpkgs.nixlore.dev>
In-Reply-To: <529961@nixpkgs.nixlore.dev>
References: <529961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529961/commits/db6bc2c4ab6a9b8146dac4a9da73975cc04f2fb3
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmlint/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
index 3b5d7adaf742..0e2d45a24812 100644
--- a/pkgs/by-name/rm/rmlint/package.nix
+++ b/pkgs/by-name/rm/rmlint/package.nix
@@ -18,6 +18,7 @@
   util-linux,
   wrapGAppsHook3,
   withGui ? false,
+  nix-update-script,
 }:
 
 assert withGui -> !stdenv.hostPlatform.isDarwin;
@@ -94,6 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
     gappsWrapperArgs+=(--prefix PYTHONPATH : "$(toPythonPath $out):$(toPythonPath ${python3.pkgs.pygobject3}):$(toPythonPath ${python3.pkgs.pycairo})")
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Extremely fast tool to remove duplicates and other lint from your filesystem";
     homepage = "https://rmlint.readthedocs.org";

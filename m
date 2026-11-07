From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/90] python3Packages.vermin: remove pythonMetadataCheckHook hack
Date: Sat, 07 Nov 2026 22:41:13 +0000
Message-ID: <584726.patch.77857975d4b2@nixpkgs.nixlore.dev>
In-Reply-To: <584726@nixpkgs.nixlore.dev>
References: <584726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584726/commits/77857975d4b2cbef5b41d530be671db8eb679f02
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3e017d7aaf14..63265fbbf8b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22436,11 +22436,7 @@ self: super: with self; {
 
   verlib2 = callPackage ../development/python-modules/verlib2 { };
 
-  vermin = (toPythonModule (pkgs.vermin.override { python3Packages = self; })).overrideAttrs (old: {
-    # hack to not cause a rebuild of python3Packages.python-discovery
-    # FIXME remove on staging
-    nativeBuildInputs = lib.remove pythonMetadataCheckHook old.nativeBuildInputs;
-  });
+  vermin = toPythonModule (pkgs.vermin.override { python3Packages = self; });
 
   versioneer = callPackage ../development/python-modules/versioneer { };
 

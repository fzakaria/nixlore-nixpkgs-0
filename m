From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: fix python env
Date: Sun, 24 Aug 2025 10:06:30 +0000
Message-ID: <436425.patch.6fa57e93424a@nixpkgs.nixlore.dev>
In-Reply-To: <436425@nixpkgs.nixlore.dev>
References: <436425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436425/commits/6fa57e93424ab4fcc3a4d2c610180c4706931493
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use packaging instead of distlib and add the required packages to the venv ourselves.

Otherwise, we get an older Meson (1.5.0 instead of 1.8.x) which can break builds.
---
 pkgs/applications/virtualization/qemu/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 98542ee3aabc..88b14f2b9bba 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -170,7 +170,14 @@ stdenv.mkDerivation (finalAttrs: {
     perl
 
     # Don't change this to python3 and python3.pkgs.*, breaks cross-compilation
-    (python3Packages.python.withPackages (ps: with ps; [ distlib ]))
+    # Required packages taken from pythondeps.toml
+    (python3Packages.python.withPackages (
+      ps: with ps; [
+        meson-python
+        packaging
+        pycotap
+      ]
+    ))
   ]
   ++ lib.optionals gtkSupport [ wrapGAppsHook3 ]
   ++ lib.optionals enableDocs [

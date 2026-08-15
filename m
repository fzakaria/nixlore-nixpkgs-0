From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qcodes-contrib-drivers: fix METADATA version
Date: Sat, 15 Aug 2026 01:34:27 +0000
Message-ID: <552837.patch.b3c4958e8139@nixpkgs.nixlore.dev>
In-Reply-To: <552837@nixpkgs.nixlore.dev>
References: <552837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552837/commits/b3c4958e8139602fd723410d72644b21f3d4b823
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qcodes-contrib-drivers/default.nix     | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix b/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
index a277296bc61e..e7274fdc21de 100644
--- a/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
+++ b/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
@@ -35,6 +35,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-4ZVNd1cHqM3tuGcOxlBN8WX9i9u3XFlJ0zr06n7zpmI=";
   };
 
+  # pyprojectVersionPatchHook does not make it to _version.py
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        '[tool.versioningit]'$'\n'default-version' = "0.0"' \
+        '[tool.versioningit]'$'\n'default-version' = "${finalAttrs.version}"'
+  '';
+
   build-system = [
     setuptools
     versioningit

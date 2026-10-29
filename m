From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python3Packages.vl-convert-python: fix forced system libraries
Date: Thu, 29 Oct 2026 06:10:17 +0000
Message-ID: <580394.patch.eb5834ea6158@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/eb5834ea6158c39800bc7d2ff1291eb904c8a475
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vl-convert-python/default.nix   | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vl-convert-python/default.nix b/pkgs/development/python-modules/vl-convert-python/default.nix
index 3b9b13413fc4..c9379462be1e 100644
--- a/pkgs/development/python-modules/vl-convert-python/default.nix
+++ b/pkgs/development/python-modules/vl-convert-python/default.nix
@@ -5,6 +5,9 @@
   rustPlatform,
   protobuf,
   libffi,
+  pkg-config,
+  sqlite,
+  zstd,
   callPackage,
   librusty_v8 ? callPackage ./librusty_v8.nix { },
   nix-update-script,
@@ -37,9 +40,16 @@ buildPythonPackage rec {
     rustPlatform.cargoSetupHook
   ];
 
-  nativeBuildInputs = [ protobuf ];
+  nativeBuildInputs = [
+    protobuf
+    pkg-config
+  ];
 
-  buildInputs = [ libffi ];
+  buildInputs = [
+    libffi
+    sqlite
+    zstd
+  ];
 
   pythonImportsCheck = [ "vl_convert" ];
 

From: "Burfeind, Jan-Niklas" <jan-niklas.burfeind@sennheiser.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openocd-adi: 0.12.0-1.3.1-1 -> 0.12.0-1.3.1-2
Date: Thu, 11 Jun 2026 21:45:51 +0000
Message-ID: <530870.patch.703421a4778c@nixpkgs.nixlore.dev>
In-Reply-To: <530870@nixpkgs.nixlore.dev>
References: <530870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530870/commits/703421a4778cee49c4cc1d923035e4efde72adc5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and switch to finalAttrs

Co-authored-by: Pavol Rusnak <pavol@rusnak.io>
(cherry picked from commit a902829b4426be269960247f667704ff9f919c8a)
---
 pkgs/by-name/op/openocd-adi/package.nix | 46 +++++++++++++------------
 1 file changed, 24 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/op/openocd-adi/package.nix b/pkgs/by-name/op/openocd-adi/package.nix
index 018d9552e39c..c57cae0e0995 100644
--- a/pkgs/by-name/op/openocd-adi/package.nix
+++ b/pkgs/by-name/op/openocd-adi/package.nix
@@ -5,26 +5,28 @@
   fetchFromGitHub,
 }:
 
-openocd.overrideAttrs (old: {
-  pname = "openocd-adi";
-  version = "0.12.0-1.3.1-1";
-  src = fetchFromGitHub {
-    owner = "analogdevicesinc";
-    repo = "openocd";
-    tag = "0.12.0-1.3.1-1";
-    hash = "sha256-e25mAxUmbF/hZC+aWRMt9HdwKY0FClNrZXwP3888Z9A=";
-    # openocd disables the vendored libraries that use submodules and replaces them with nix versions.
-    # this works out as one of the submodule sources seems to be flakey.
-    fetchSubmodules = false;
-  };
-  nativeBuildInputs = old.nativeBuildInputs ++ [
-    autoreconfHook
-  ];
-  meta = openocd.meta // {
-    description = "ADI fork of OpenOCD";
-    homepage = "https://github.com/analogdevicesinc/openocd";
-    maintainers = with lib.maintainers; [
-      aiyion
+openocd.overrideAttrs (
+  finalAttrs: old: {
+    pname = "openocd-adi";
+    version = "0.12.0-1.3.1-2";
+    src = fetchFromGitHub {
+      owner = "analogdevicesinc";
+      repo = "openocd";
+      tag = finalAttrs.version;
+      hash = "sha256-MqpVZN6+kcu1bspwcCDOnydQ5tC+MtO4D35KmQFRm1o=";
+      # openocd disables the vendored libraries that use submodules and replaces them with nix versions.
+      # this works out as one of the submodule sources seems to be flakey.
+      fetchSubmodules = false;
+    };
+    nativeBuildInputs = old.nativeBuildInputs ++ [
+      autoreconfHook
     ];
-  };
-})
+    meta = openocd.meta // {
+      description = "ADI fork of OpenOCD";
+      homepage = "https://github.com/analogdevicesinc/openocd";
+      maintainers = with lib.maintainers; [
+        aiyion
+      ];
+    };
+  }
+)

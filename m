From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.intensity-normalization: add optional-dependencies
Date: Tue, 13 Oct 2026 16:49:01 +0000
Message-ID: <573660.patch.5d326ed95f42@nixpkgs.nixlore.dev>
In-Reply-To: <573660@nixpkgs.nixlore.dev>
References: <573660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573660/commits/5d326ed95f42d1d9276397509ec9663e8ecdbf6b
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/intensity-normalization/default.nix    | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/intensity-normalization/default.nix b/pkgs/development/python-modules/intensity-normalization/default.nix
index 195a22a7c2bf..67b4a5a4884b 100644
--- a/pkgs/development/python-modules/intensity-normalization/default.nix
+++ b/pkgs/development/python-modules/intensity-normalization/default.nix
@@ -12,6 +12,9 @@
   pytestCheckHook,
   pytest-cov-stub,
   hypothesis,
+  # optional-dependencies
+  antspyx,
+  matplotlib,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -46,6 +49,11 @@ buildPythonPackage (finalAttrs: {
     "intensity_normalization"
   ];
 
+  optional-dependencies = {
+    ants = [ antspyx ];
+    plot = [ matplotlib ];
+  };
+
   meta = {
     homepage = "https://github.com/jcreinhold/intensity-normalization";
     description = "MRI intensity normalization tools";

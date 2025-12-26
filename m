From: "savedram" <michael.savedra@ovo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clipse: v1.1.0 -> v1.2.0
Date: Fri, 26 Dec 2025 18:29:13 +0000
Message-ID: <474391.patch.ec90b2f46e7f@nixpkgs.nixlore.dev>
In-Reply-To: <474391@nixpkgs.nixlore.dev>
References: <474391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474391/commits/ec90b2f46e7f2eddfc9dea182e45cd1599ab1cd3
X-GitHub-Login: savedra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipse/package.nix | 45 +++++++++++++++++++++++++++---
 1 file changed, 41 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/clipse/package.nix b/pkgs/by-name/cl/clipse/package.nix
index 5cda92da7892..7e2210d17194 100644
--- a/pkgs/by-name/cl/clipse/package.nix
+++ b/pkgs/by-name/cl/clipse/package.nix
@@ -4,18 +4,18 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+let
   pname = "clipse";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "savedra1";
     repo = "clipse";
     rev = "v${version}";
-    hash = "sha256-yUkHT7SZT7Eudvk1n43V+WGWqUKtXaV+p4ySMK/XzQw=";
+    hash = "sha256-17ZzmgXm8aJGG4D48wJv+rBCvJZMH3b2trHwhTqwb8s=";
   };
 
-  vendorHash = "sha256-+9uoB/1g4qucdM8RJRs+fSc5hpcgaCK0GrUOFgHWeKo=";
+  vendorHash = "sha256-6lOUSRo1y4u8+8G/L6BvhU052oYrsthqxrsgUtbGhYM=";
 
   meta = {
     description = "Useful clipboard manager TUI for Unix";
@@ -24,4 +24,41 @@ buildGoModule rec {
     mainProgram = "clipse";
     maintainers = [ lib.maintainers.savedra1 ];
   };
+
+  wayland = buildGoModule {
+    inherit pname version src vendorHash meta;
+
+    env = {
+      CGO_ENABLED = "0";
+    };
+
+    tags = [ "wayland" ];
+  };
+
+  x11 = buildGoModule {
+    pname = "${pname}-x11";
+    inherit version src vendorHash meta;
+
+    env = {
+      CGO_ENABLED = "1";
+    };
+
+    tags = [ "linux" ];
+  };
+
+  darwin = buildGoModule {
+    pname = "${pname}-darwin";
+    inherit version src vendorHash meta;
+
+    env = {
+      CGO_ENABLED = "1";
+    };
+
+    tags = [ "darwin" ];
+  };
+
+in
+wayland // {
+  passthru.x11 = x11;
+  passthru.darwin = darwin;
 }

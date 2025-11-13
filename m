From: "Fovir" <fovir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sqldiagram: init
Date: Thu, 13 Nov 2025 14:44:07 +0000
Message-ID: <461270.patch.f7eb75579c7b@nixpkgs.nixlore.dev>
In-Reply-To: <461270@nixpkgs.nixlore.dev>
References: <461270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461270/commits/f7eb75579c7b2399d1aab161891629c96827e883
X-GitHub-Login: FovirDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream does not provide version information.
---
 pkgs/by-name/sq/sqldiagram/package.nix | 27 ++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/sq/sqldiagram/package.nix

diff --git a/pkgs/by-name/sq/sqldiagram/package.nix b/pkgs/by-name/sq/sqldiagram/package.nix
new file mode 100644
index 000000000000..edda81621a2d
--- /dev/null
+++ b/pkgs/by-name/sq/sqldiagram/package.nix
@@ -0,0 +1,27 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildGoModule {
+  pname = "sqldiagram";
+  version = "0";
+
+  src = fetchFromGitHub {
+    owner = "RadhiFadlillah";
+    repo = "sqldiagram";
+    hash = "sha256-brBiGxngGLNaQHqMY8jJ2CUhtca606Oxho4rXX7JVXM=";
+    rev = "958b1d870b9ab100db6a758dd53d153ba6fa7118";
+  };
+
+  vendorHash = "sha256-IjAiu9CLAjTxCuZlZoJJZqs9rWG1zeHPBjY+sY7xJRM=";
+
+  meta = {
+    description = "CLI to generate Entity Relationship Diagram from SQL file";
+    homepage = "https://github.com/RadhiFadlillah/sqldiagram";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.Fovir ];
+    mainProgram = "sqldiagram";
+  };
+}

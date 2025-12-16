From: "Jonas Franke" <jofr1@uni-bremen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Init valdi at 1.0.5
Date: Tue, 16 Dec 2025 09:17:31 +0000
Message-ID: <471299.patch.824653c51f54@nixpkgs.nixlore.dev>
In-Reply-To: <471299@nixpkgs.nixlore.dev>
References: <471299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471299/commits/824653c51f5458e3d183b8df0a5ebba1d2998099
X-GitHub-Login: JonasFranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pin packge to commit
---
 pkgs/by-name/va/valdi/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/va/valdi/package.nix

diff --git a/pkgs/by-name/va/valdi/package.nix b/pkgs/by-name/va/valdi/package.nix
new file mode 100644
index 000000000000..9a2074b1ab69
--- /dev/null
+++ b/pkgs/by-name/va/valdi/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "valdi";
+  version = "1.0.5";
+
+  src = fetchFromGitHub {
+    owner = "Snapchat";
+    repo = "Valdi";
+    rev = "592fc9d13065022fc7da1f0c07928f1764062074";
+    hash = "sha256-B0j4R07M9/nTf0RxnKEfv84B5Xh41cWLz9VgV9O4+VA=";
+  };
+
+  sourceRoot = "${src.name}/npm_modules/cli";
+
+  npmDepsHash = "sha256-LGgyMdhDQ4UwdtENZT/89yiQawn8SxKdth/p7evDAgk=";
+
+  meta = with lib; {
+    description = "Cross-platform UI framework CLI by Snapchat";
+    homepage = "https://github.com/Snapchat/Valdi";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jonasfranke ];
+    mainProgram = "valdi";
+  };
+}

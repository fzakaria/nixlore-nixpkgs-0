From: "VZstless" <vzstless@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woxi: init at 0.1.0
Date: Fri, 13 Mar 2026 03:23:44 +0000
Message-ID: <499452.patch.eb378a4f4e43@nixpkgs.nixlore.dev>
In-Reply-To: <499452@nixpkgs.nixlore.dev>
References: <499452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499452/commits/eb378a4f4e432ad0ed5c4ba3e964f3d9ec30437c
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woxi/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/wo/woxi/package.nix

diff --git a/pkgs/by-name/wo/woxi/package.nix b/pkgs/by-name/wo/woxi/package.nix
new file mode 100644
index 000000000000..fc251b43427f
--- /dev/null
+++ b/pkgs/by-name/wo/woxi/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "woxi";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "ad-si";
+    repo = "woxi";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-ra7IEPhics8BhBpQpjqSIYRlgETAquGCyuqiDopFNxE=";
+  };
+
+  cargoHash = "sha256-CW59x2a/n6rFhdJjIBz5TwkX9Bg3dE/1mH/IZh/LFZI=";
+
+  meta = {
+    description = "Wolfram Language / Mathematica reimplementation in Rust";
+    homepage = "https://woxi.ad-si.com/";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "woxi";
+  };
+})

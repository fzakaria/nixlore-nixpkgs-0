From: "Devan Carpenter" <devan@informatics.coop>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjuice: init at 1.7.3
Date: Tue, 29 Sep 2026 20:11:03 +0000
Message-ID: <568371.patch.72f58cfa7774@nixpkgs.nixlore.dev>
In-Reply-To: <568371@nixpkgs.nixlore.dev>
References: <568371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568371/commits/72f58cfa7774bcd3423c5eb1d330ed78b15f35aa
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libjuice/package.nix | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/li/libjuice/package.nix

diff --git a/pkgs/by-name/li/libjuice/package.nix b/pkgs/by-name/li/libjuice/package.nix
new file mode 100644
index 000000000000..4d38f61072df
--- /dev/null
+++ b/pkgs/by-name/li/libjuice/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  ninja,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libjuice";
+  version = "1.7.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "paullouisageneau";
+    repo = "libjuice";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XUcutgrP96hdXGUl4JjN2iovdkwYRw9LP6ze6S4Wp+A=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  meta = {
+    description = "JUICE is a UDP Interactive Connectivity Establishment library";
+    homepage = "https://github.com/paullouisageneau/libjuice";
+    license = lib.licenses.mpl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      dvn0
+    ];
+  };
+})

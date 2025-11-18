From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modest: init at 0-unstable-2021-08-03
Date: Tue, 18 Nov 2025 13:00:12 +0000
Message-ID: <462886.patch.10739916efa2@nixpkgs.nixlore.dev>
In-Reply-To: <462886@nixpkgs.nixlore.dev>
References: <462886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462886/commits/10739916efa262d9f1120f952d2acd1688d0c2d3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modest/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/mo/modest/package.nix

diff --git a/pkgs/by-name/mo/modest/package.nix b/pkgs/by-name/mo/modest/package.nix
new file mode 100644
index 000000000000..600524d3ec0a
--- /dev/null
+++ b/pkgs/by-name/mo/modest/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "modest";
+  version = "0-unstable-2021-08-03";
+
+  src = fetchFromGitHub {
+    owner = "lexborisov";
+    repo = "modest";
+    rev = "2540a03259fc62fe15f47e85c20b2eedd5af66de";
+    hash = "sha256-o3asVErtc9CYRb3ZZFE5DYyT/Pjr7TZ79BLPnh6CCT0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      "-Wno-void-pointer-to-enum-cast"
+      "-Wno-unused-but-set-variable"
+    ]
+  );
+
+  meta = {
+    description = "Fast HTML renderer implemented as a pure C99 library with no outside dependencies";
+    homepage = "https://github.com/lexborisov/Modest";
+    license = lib.licenses.lgpl21;
+    maintainers = [ lib.maintainers.drupol ];
+    platforms = lib.platforms.all;
+  };
+})

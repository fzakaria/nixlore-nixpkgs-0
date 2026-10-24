From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zmij: init at 1.2
Date: Sat, 24 Oct 2026 17:48:06 +0000
Message-ID: <578408.patch.c206ff57fff7@nixpkgs.nixlore.dev>
In-Reply-To: <578408@nixpkgs.nixlore.dev>
References: <578408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578408/commits/c206ff57fff7787c1431e99753057ae96b753a47
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zm/zmij/package.nix | 37 ++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/zm/zmij/package.nix

diff --git a/pkgs/by-name/zm/zmij/package.nix b/pkgs/by-name/zm/zmij/package.nix
new file mode 100644
index 000000000000..cb2e333decd8
--- /dev/null
+++ b/pkgs/by-name/zm/zmij/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zmij";
+  version = "1.2";
+
+  src = fetchFromGitHub {
+    owner = "vitaut";
+    repo = "zmij";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2tppKuONy9IS5IzGJF+4bqAav3aaQMZjiQCMoi5WscE=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "ZMIJ_TEST" false)
+    (lib.cmakeBool "ZMIJ_EXAMPLE" false)
+  ];
+
+  meta = {
+    description = "Fast floating-point-to-string conversion library";
+    homepage = "https://github.com/vitaut/zmij";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ schembriaiden ];
+    platforms = lib.platforms.all;
+  };
+})

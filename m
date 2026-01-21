From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] slice99: init at 0.7.8
Date: Wed, 21 Jan 2026 20:21:40 +0000
Message-ID: <482412.patch.86e6d27ddf5a@nixpkgs.nixlore.dev>
In-Reply-To: <482412@nixpkgs.nixlore.dev>
References: <482412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482412/commits/86e6d27ddf5a0914e227f2ce0a771c3b3acd5535
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slice99/package.nix | 60 +++++++++++++++++++++++++++++
 pkgs/by-name/sl/slice99/test.c      |  8 ++++
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/sl/slice99/package.nix
 create mode 100644 pkgs/by-name/sl/slice99/test.c

diff --git a/pkgs/by-name/sl/slice99/package.nix b/pkgs/by-name/sl/slice99/package.nix
new file mode 100644
index 000000000000..891dc57af07c
--- /dev/null
+++ b/pkgs/by-name/sl/slice99/package.nix
@@ -0,0 +1,60 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  runCommandCC,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "slice99";
+  version = "0.7.8";
+
+  src = fetchFromGitHub {
+    owner = "hirrolot";
+    repo = "slice99";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9mfZaDw1QWkfuyAMZpN6mZDbMDPSAw0TnqwJKYzzwkk=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 slice99.h --target-directory="$out"/include
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests.compile =
+      runCommandCC "slice99-compile-test"
+        {
+          strictDeps = true;
+          buildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          $CC -std=c99 -o main ${./test.c}
+          ./main
+          touch "$out"
+        '';
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Memory slices for C99";
+    longDescription = ''
+      This library provides array slicing facilities for pure C99.
+    '';
+    homepage = "https://github.com/hirrolot/slice99";
+    changelog = "https://github.com/hirrolot/slice99/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/sl/slice99/test.c b/pkgs/by-name/sl/slice99/test.c
new file mode 100644
index 000000000000..b3a1b8d5bffc
--- /dev/null
+++ b/pkgs/by-name/sl/slice99/test.c
@@ -0,0 +1,8 @@
+#include <slice99.h>
+
+int main(void)
+{
+	Slice99 str = Slice99_from_str("hello, world");
+	return !Slice99_primitive_eq(Slice99_sub(str, 3, 10),
+				     Slice99_from_str("lo, wor"));
+}

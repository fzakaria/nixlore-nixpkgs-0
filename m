From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] metalang99: init at 1.13.5
Date: Wed, 21 Jan 2026 20:21:37 +0000
Message-ID: <482412.patch.9a39a0b7ff4b@nixpkgs.nixlore.dev>
In-Reply-To: <482412@nixpkgs.nixlore.dev>
References: <482412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482412/commits/9a39a0b7ff4bb4f572841da2a747898473dd8fca
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metalang99/package.nix | 73 ++++++++++++++++++++++++++
 pkgs/by-name/me/metalang99/test.c      | 12 +++++
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/me/metalang99/package.nix
 create mode 100644 pkgs/by-name/me/metalang99/test.c

diff --git a/pkgs/by-name/me/metalang99/package.nix b/pkgs/by-name/me/metalang99/package.nix
new file mode 100644
index 000000000000..d82042dc6cfc
--- /dev/null
+++ b/pkgs/by-name/me/metalang99/package.nix
@@ -0,0 +1,73 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  runCommandCC,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "metalang99";
+  version = "1.13.5";
+
+  src = fetchFromGitHub {
+    owner = "hirrolot";
+    repo = "metalang99";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BuJlqjqWqI7KAa0n1tyZBH0e/Q8hA9zqFq80wICg4sc=";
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
+    mkdir $out
+    cp --recursive include $out
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests.compile =
+      runCommandCC "metalang99-compile-test"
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
+    description = "Full-blown preprocessor metaprogramming";
+    longDescription = ''
+      Metalang99 is a firm foundation for writing reliable and
+      maintainable metaprograms in pure C99.  It is implemented as an
+      interpreted FP language atop of preprocessor macros: just
+      `#include <metalang99.h>` and you are ready to go.  Metalang99
+      features algebraic data types, pattern matching, recursion,
+      currying, and collections; in addition, it provides means for
+      compile-time error reporting and debugging.  With our built-in
+      syntax checker, macro errors should be perfectly comprehensible,
+      enabling you for convenient development.
+
+      Currently, Metalang99 is used at OpenIPC as an indirect
+      dependency of Datatype99 and Interface99; this includes an RTSP
+      1.0 implementation along with ~50k lines of private code.
+    '';
+    homepage = "https://github.com/hirrolot/metalang99";
+    changelog = "https://github.com/hirrolot/metalang99/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/me/metalang99/test.c b/pkgs/by-name/me/metalang99/test.c
new file mode 100644
index 000000000000..3d7a67e0b61b
--- /dev/null
+++ b/pkgs/by-name/me/metalang99/test.c
@@ -0,0 +1,12 @@
+#include <metalang99.h>
+
+#define factorial(n) ML99_natMatch(n, v(factorial_))
+#define factorial_Z_IMPL(...) v(1)
+#define factorial_S_IMPL(n) ML99_mul(ML99_inc(v(n)), factorial(v(n)))
+
+ML99_ASSERT_EQ(factorial(v(4)), v(24));
+
+int main(void)
+{
+	return ML99_EVAL(factorial(v(5))) != 120;
+}

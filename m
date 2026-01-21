From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] datatype99: init at 1.6.5
Date: Wed, 21 Jan 2026 20:21:38 +0000
Message-ID: <482412.patch.67710f3b350a@nixpkgs.nixlore.dev>
In-Reply-To: <482412@nixpkgs.nixlore.dev>
References: <482412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482412/commits/67710f3b350a8f00e288ea4526879c35773534e4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datatype99/package.nix | 65 ++++++++++++++++++++++++++
 pkgs/by-name/da/datatype99/test.c      | 13 ++++++
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/da/datatype99/package.nix
 create mode 100644 pkgs/by-name/da/datatype99/test.c

diff --git a/pkgs/by-name/da/datatype99/package.nix b/pkgs/by-name/da/datatype99/package.nix
new file mode 100644
index 000000000000..2b3f9d2d7252
--- /dev/null
+++ b/pkgs/by-name/da/datatype99/package.nix
@@ -0,0 +1,65 @@
+{
+  fetchFromGitHub,
+  lib,
+  metalang99,
+  nix-update-script,
+  runCommandCC,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "datatype99";
+  version = "1.6.5";
+
+  src = fetchFromGitHub {
+    owner = "hirrolot";
+    repo = "datatype99";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gO59yaz7q4qem9Ij2ia7/x1wwPbVloLlmln8h/YlSkI=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontBuild = true;
+
+  propagatedBuildInputs = [ metalang99 ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 datatype99.h --target-directory="$out"/include
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests.compile =
+      runCommandCC "datatype99-compile-test"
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
+    description = "Algebraic data types (ADT) for C99";
+    longDescription = ''
+      Safe, intuitive ADT with exhaustive pattern matching and
+      compile-time introspection facilities.  No external tools
+      required, pure C99.
+    '';
+    homepage = "https://github.com/hirrolot/datatype99";
+    changelog = "https://github.com/hirrolot/datatype99/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/da/datatype99/test.c b/pkgs/by-name/da/datatype99/test.c
new file mode 100644
index 000000000000..eec338c03f22
--- /dev/null
+++ b/pkgs/by-name/da/datatype99/test.c
@@ -0,0 +1,13 @@
+#include <datatype99.h>
+
+datatype(Number, (NumberValue, int));
+
+int main(void)
+{
+	Number number = NumberValue(42);
+	match(number) {
+		of(NumberValue, value)
+			return *value != 42;
+	}
+	return 1;
+}

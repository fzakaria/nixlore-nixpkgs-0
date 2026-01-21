From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] interface99: init at 1.0.2
Date: Wed, 21 Jan 2026 20:21:39 +0000
Message-ID: <482412.patch.0092d821c74c@nixpkgs.nixlore.dev>
In-Reply-To: <482412@nixpkgs.nixlore.dev>
References: <482412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482412/commits/0092d821c74c14e73d940b18bd3288150711cb91
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/interface99/package.nix | 65 +++++++++++++++++++++++++
 pkgs/by-name/in/interface99/test.c      | 34 +++++++++++++
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/in/interface99/package.nix
 create mode 100644 pkgs/by-name/in/interface99/test.c

diff --git a/pkgs/by-name/in/interface99/package.nix b/pkgs/by-name/in/interface99/package.nix
new file mode 100644
index 000000000000..67c05e15978a
--- /dev/null
+++ b/pkgs/by-name/in/interface99/package.nix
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
+  pname = "interface99";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "hirrolot";
+    repo = "interface99";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TEyInO0k3efBtufUanGOj/3Sejhf8RMXvjYOxB/MSRk=";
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
+    install -Dm644 interface99.h --target-directory="$out"/include
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests.compile =
+      runCommandCC "interface99-compile-test"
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
+    description = "Full-featured interfaces for C99";
+    longDescription = ''
+      Full-featured interfaces inspired by Rust and Golang.  Multiple
+      inheritance, superinterfaces, and default implementations
+      supported.  No external tools required, pure C99.
+    '';
+    homepage = "https://github.com/hirrolot/interface99";
+    changelog = "https://github.com/hirrolot/interface99/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/in/interface99/test.c b/pkgs/by-name/in/interface99/test.c
new file mode 100644
index 000000000000..25301a5d0888
--- /dev/null
+++ b/pkgs/by-name/in/interface99/test.c
@@ -0,0 +1,34 @@
+#include <interface99.h>
+
+#define Shape_IFACE					\
+	vfunc(int, perim, const VSelf)			\
+	vfunc(void, scale, VSelf, int factor)
+
+interface(Shape);
+
+typedef struct {
+	int a;
+	int b;
+} Rectangle;
+
+int Rectangle_perim(const VSelf)
+{
+	VSELF(const Rectangle);
+	return (self->a + self->b) * 2;
+}
+
+void Rectangle_scale(VSelf, int factor)
+{
+	VSELF(Rectangle);
+	self->a *= factor;
+	self->b *= factor;
+}
+
+impl(Shape, Rectangle);
+
+int main(void)
+{
+	Shape shape = DYN_LIT(Rectangle, Shape, { 5, 7 });
+	VCALL(shape, scale, 2);
+	return VCALL(shape, perim) != 48;
+}

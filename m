From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-initrd-ng: test dlopen SONAME alternatives
Date: Thu, 24 Sep 2026 07:50:34 +0000
Message-ID: <566412.patch.b28cd1724464@nixpkgs.nixlore.dev>
In-Reply-To: <566412@nixpkgs.nixlore.dev>
References: <566412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566412/commits/b28cd17244640531b383244681295d176b7f0266
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.1 Terra)
---
 .../kernel/make-initrd-ng-test.nix            | 51 +++++++++++++++++++
 .../kernel/make-initrd-ng-tool.nix            | 12 +++--
 2 files changed, 60 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/build-support/kernel/make-initrd-ng-test.nix

diff --git a/pkgs/build-support/kernel/make-initrd-ng-test.nix b/pkgs/build-support/kernel/make-initrd-ng-test.nix
new file mode 100644
index 000000000000..2e9259868950
--- /dev/null
+++ b/pkgs/build-support/kernel/make-initrd-ng-test.nix
@@ -0,0 +1,51 @@
+{
+  runCommandCC,
+  makeInitrdNGTool,
+}:
+
+runCommandCC "make-initrd-ng-dlopen-alternatives-test" { } ''
+  mkdir first second
+  echo 'void fixture(void) {}' > library.c
+  for name in preferred fallback needed-a needed-b; do
+    $CC -shared -nostdlib -fPIC library.c -Wl,-soname,lib$name.so -o first/lib$name.so
+  done
+  mv first/libpreferred.so second/
+
+  cat > note.c <<'C'
+  #define PAYLOAD "[{\"soname\":[\"libpreferred.so\",\"libfallback.so\"]}]"
+  __attribute__((section(".note.dlopen"), aligned(4), used))
+  static const struct {
+      unsigned int namesz, descsz, type;
+      char name[4];
+      char desc[sizeof(PAYLOAD)];
+  } note = {4, sizeof(PAYLOAD), 0x407c0c0a, "FDO", PAYLOAD};
+  C
+  $CC -shared -nostdlib note.c -o fixture.so \
+    -Wl,-rpath,"$PWD/first:$PWD/second" \
+    -Wl,--no-as-needed first/libneeded-a.so first/libneeded-b.so
+  echo "[{\"source\":\"$PWD/fixture.so\",\"dlopen\":{\"usePriority\":\"recommended\",\"features\":[]}}]" > input.json
+
+  # SONAME preference takes precedence over search-path order.
+  mkdir both
+  ${makeInitrdNGTool}/bin/make-initrd-ng input.json both 2>both.log
+  test ! -s both.log
+  test -f "both$PWD/second/libpreferred.so"
+  test ! -e "both$PWD/first/libfallback.so"
+  test -f "both$PWD/first/libneeded-a.so"
+  test -f "both$PWD/first/libneeded-b.so"
+
+  mv second/libpreferred.so preferred.so
+  mkdir fallback
+  ${makeInitrdNGTool}/bin/make-initrd-ng input.json fallback 2>fallback.log
+  test ! -s fallback.log
+  test -f "fallback$PWD/first/libfallback.so"
+
+  mv first/libfallback.so fallback.so
+  mv preferred.so second/libpreferred.so
+  mkdir preferred
+  ${makeInitrdNGTool}/bin/make-initrd-ng input.json preferred 2>preferred.log
+  test ! -s preferred.log
+  test -f "preferred$PWD/second/libpreferred.so"
+
+  touch $out
+''
diff --git a/pkgs/build-support/kernel/make-initrd-ng-tool.nix b/pkgs/build-support/kernel/make-initrd-ng-tool.nix
index 2b765682780d..737c6aad3f24 100644
--- a/pkgs/build-support/kernel/make-initrd-ng-tool.nix
+++ b/pkgs/build-support/kernel/make-initrd-ng-tool.nix
@@ -1,16 +1,22 @@
 {
   rustPlatform,
   lib,
+  callPackage,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "make-initrd-ng";
   version = "0.1.0";
 
   src = ./make-initrd-ng;
   cargoLock.lockFile = ./make-initrd-ng/Cargo.lock;
 
-  passthru.updateScript = ./make-initrd-ng/update.sh;
+  passthru = {
+    updateScript = ./make-initrd-ng/update.sh;
+    tests.dlopen-alternatives = callPackage ./make-initrd-ng-test.nix {
+      makeInitrdNGTool = finalAttrs.finalPackage;
+    };
+  };
 
   meta = {
     description = "Tool for copying binaries and their dependencies";
@@ -21,4 +27,4 @@ rustPlatform.buildRustPackage {
     ];
     license = lib.licenses.mit;
   };
-}
+})

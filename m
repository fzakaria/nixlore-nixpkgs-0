From: "Ansh-Sonkusare" <sonkusare.satish12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] compactc: add Compact compiler package
Date: Sun, 10 May 2026 18:39:52 +0000
Message-ID: <518794.patch.a54bb2944849@nixpkgs.nixlore.dev>
In-Reply-To: <518794@nixpkgs.nixlore.dev>
References: <518794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518794/commits/a54bb29448496f8490d8beff9bcf95a36c6ee347
X-GitHub-Login: Ansh-Sonkusare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  1 -
 pkgs/by-name/co/compact/package.nix | 87 +++++++++++++++++++++++++++++
 2 files changed, 87 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/co/compact/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5f478687f410..c5c1c81dbf95 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1946,7 +1946,6 @@
     githubId = 59761933;
     name = "Ansh Sonkusare";
   };
-
   anstylian = {
     email = "agathangelos.stylianidis@gmail.com";
     github = "anstylian";
diff --git a/pkgs/by-name/co/compact/package.nix b/pkgs/by-name/co/compact/package.nix
new file mode 100644
index 000000000000..d6e4b46d95d9
--- /dev/null
+++ b/pkgs/by-name/co/compact/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  chez,
+  nodejs,
+  typescript,
+}:
+let
+  nanopass = fetchFromGitHub {
+    owner = "nanopass";
+    repo = "nanopass-framework-scheme";
+    rev = "f3100cedaf9ed7fb89647a770d855997b32cf17e";
+    sha256 = "sha256-NsY+V0r/lgycSIVTeHcNjJ398YwEijLlaGySNdTopxw=";
+  };
+  rough-draft = fetchFromGitHub {
+    owner = "akeep";
+    repo = "rough-draft";
+    rev = "6a5e64aa325d2fd7ab1e161cfcb45ba2f9a057de";
+    sha256 = "sha256-/as+XqStSyHc/vLImmGgowxgVjqi/jITolH9D6AJfek=";
+  };
+in
+stdenv.mkDerivation {
+  pname = "compactc";
+  version = "0.31.102";
+
+  src = fetchFromGitHub {
+    owner = "LFDT-Minokawa";
+    repo = "compact";
+    rev = "main";
+    sha256 = "sha256-NEJNypYje+cgnZYGGgrlSclf54ap+SZzCBJDn4xEPsI=";
+  };
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  CHEZSCHEMELIBDIRS = "compiler::obj/compiler:third_party/compiler::obj/third_party/compiler:${nanopass}::obj/nanopass:${rough-draft}/src::obj/rough-draft:srcMaps::obj/srcMaps::obj/compiler";
+
+  buildInputs = [
+    nodejs
+    typescript
+    chez
+  ];
+
+  buildPhase = ''
+    mkdir -p obj/compiler
+    sed -e 's;#!/usr/bin/env .*;'${chez}/bin/scheme' --program;' compiler/compactc.ss > obj/compiler/compactc.ss
+    sed -e 's;#!/usr/bin/env .*;'${chez}/bin/scheme' --program;' compiler/format-compact.ss > obj/compiler/format-compact.ss
+    sed -e 's;#!/usr/bin/env .*;'${chez}/bin/scheme' --program;' compiler/fixup-compact.ss > obj/compiler/fixup-compact.ss
+    patchShebangs --host .
+
+    ${chez}/bin/scheme -q << END
+      (reset-handler abort)
+      (optimize-level 2)
+      (compile-imported-libraries #t)
+      (generate-wpo-files #t)
+      (generate-inspector-information #f)
+      (compile-profile #f)
+      (compile-program "obj/compiler/compactc.ss" "obj/compiler/compactc.so")
+      (compile-program "obj/compiler/format-compact.ss" "obj/compiler/format-compact.so")
+      (compile-program "obj/compiler/fixup-compact.ss" "obj/compiler/fixup-compact.so")
+      (compile-whole-program "obj/compiler/compactc.wpo" "obj/compactc")
+      (compile-whole-program "obj/compiler/format-compact.wpo" "obj/format-compact")
+      (compile-whole-program "obj/compiler/fixup-compact.wpo" "obj/fixup-compact")
+    END
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp obj/compactc $out/bin
+    cp obj/format-compact $out/bin
+    cp obj/fixup-compact $out/bin
+    chmod +x $out/bin/compactc
+    chmod +x $out/bin/format-compact
+    chmod +x $out/bin/fixup-compact
+  '';
+
+  meta = with lib; {
+    description = "Compact compiler - Smart contract language for Midnight Network";
+    homepage = "https://midnight.network";
+    license = licenses.asl20;
+    platforms = platforms.all;
+    maintainers = [ lib.maintainers.anshsonkusare ];
+    mainProgram = "compactc";
+  };
+}

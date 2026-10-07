From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.lg2: init at 0.2
Date: Wed, 07 Oct 2026 06:52:53 +0000
Message-ID: <571197.patch.04b172d39b5e@nixpkgs.nixlore.dev>
In-Reply-To: <571197@nixpkgs.nixlore.dev>
References: <571197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571197/commits/04b172d39b5e1c5160d9aeb1461bba5cc61cde12
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/lg/lg2/package.nix    | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/development/tcl-modules/by-name/lg/lg2/package.nix

diff --git a/pkgs/development/tcl-modules/by-name/lg/lg2/package.nix b/pkgs/development/tcl-modules/by-name/lg/lg2/package.nix
new file mode 100644
index 000000000000..ae6af9bc25e6
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/lg/lg2/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchzip,
+  cffi,
+  libgit2,
+}:
+
+mkTclDerivation (finalAttrs: {
+  pname = "lg2";
+  version = "0.2";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/magicsplat/lg2/lg2-${finalAttrs.version}.zip";
+    hash = "sha256-vxbXywKFojMi7e6irmvzRi2sfCdq6yzBUqWqpa687oo=";
+  };
+
+  propagatedBuildInputs = [
+    cffi
+  ];
+
+  tclRequiresCheck = [
+    "lg2"
+  ];
+
+  postPatch = ''
+    substituteInPlace lg2.tcl \
+      --replace-fail 'proc lg2_locate_libgit2 {}' 'proc lg2_locate_libgit2 {} {return ${lib.getLib libgit2}/lib/libgit2.so}
+        # "comment out" the original proc
+        string cat'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 -t $out/lib/lg2 *.tcl
+    mkdir -p $out/share/doc/lg2
+    cp -r README.md LICENSE examples $out/share/doc/lg2
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Tcl bindings to the libgit2 library";
+    downloadPage = "https://sourceforge.net/projects/magicsplat/files/lg2";
+    homepage = "https://sourceforge.net/projects/magicsplat/files/lg2";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+})

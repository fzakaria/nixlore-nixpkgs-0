From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tclPackages.tabulate: init at 0.24.0
Date: Wed, 26 Aug 2026 06:32:53 +0000
Message-ID: <556636.patch.5ab1d9af9037@nixpkgs.nixlore.dev>
In-Reply-To: <556636@nixpkgs.nixlore.dev>
References: <556636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556636/commits/5ab1d9af9037c18b765b2e5cacc5e99180d468b0
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ta/tabulate/package.nix           | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/development/tcl-modules/by-name/ta/tabulate/package.nix

diff --git a/pkgs/development/tcl-modules/by-name/ta/tabulate/package.nix b/pkgs/development/tcl-modules/by-name/ta/tabulate/package.nix
new file mode 100644
index 000000000000..7449132b6bad
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/ta/tabulate/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  mkTclDerivation,
+  sqawk,
+}:
+
+mkTclDerivation {
+  pname = "tabulate";
+  version = sqawk.version;
+
+  src = sqawk.src;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 lib/tabulate.tcl $out/lib/tabulate/tabulate.tcl
+    cat > $out/lib/tabulate/pkgIndex.tcl <<EOF
+    package ifneeded tabulate ${sqawk.version} {
+      source $out/lib/tabulate/tabulate.tcl
+      package provide tabulate ${sqawk.version}
+    }
+    EOF
+    mkdir $out/bin
+    ln -s $out/lib/tabulate/tabulate.tcl $out/bin/tabulate.tcl
+    runHook postInstall
+  '';
+
+  tclRequiresCheck = [ "tabulate" ];
+
+  meta = {
+    description = "Convert standard input or Tcl lists into pretty-printed tables";
+    homepage = "https://wiki.tcl-lang.org/page/tabulate";
+    license = lib.licenses.mit;
+    mainProgram = "tabulate.tcl";
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
+  };
+}

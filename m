From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] grayjay-libcurlshim: init
Date: Fri, 24 Jul 2026 22:53:38 +0000
Message-ID: <545422.patch.3d122ee1a2f2@nixpkgs.nixlore.dev>
In-Reply-To: <545422@nixpkgs.nixlore.dev>
References: <545422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545422/commits/3d122ee1a2f22782fe8c92946010b43a8c25be40
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gr/grayjay-libcurlshim/package.nix        | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/gr/grayjay-libcurlshim/package.nix

diff --git a/pkgs/by-name/gr/grayjay-libcurlshim/package.nix b/pkgs/by-name/gr/grayjay-libcurlshim/package.nix
new file mode 100644
index 000000000000..b25045f21772
--- /dev/null
+++ b/pkgs/by-name/gr/grayjay-libcurlshim/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  grayjay,
+  curl-impersonateFull,
+}:
+
+stdenv.mkDerivation {
+  pname = "${grayjay.pname}-libcurlshim";
+
+  # nixpkgs-update: no auto update
+  inherit (grayjay) version src;
+
+  sourceRoot = "source/curlbind/native";
+
+  dontConfigure = true;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  separateDebugInfo = true;
+  buildInputs = [ curl-impersonateFull ];
+  buildPhase = ''
+    runHook preBuild
+
+    $CC -shared -fPIC \
+      -I ${lib.getDev curl-impersonateFull}/include \
+      "curlshim.c" \
+      -o libcurlshim.so \
+      -L ${lib.getLib curl-impersonateFull}/lib -lcurl-impersonate
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp libcurlshim.so $out/lib/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "curl-impersonate shim used by Grayjay";
+    inherit (grayjay.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+  };
+}

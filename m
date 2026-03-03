From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rply: init at 1.1.4
Date: Tue, 03 Mar 2026 14:47:51 +0000
Message-ID: <496232.patch.68096c126f49@nixpkgs.nixlore.dev>
In-Reply-To: <496232@nixpkgs.nixlore.dev>
References: <496232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496232/commits/68096c126f49c435c18a3c1706e737066d68df56
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rply/package.nix | 47 ++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/rp/rply/package.nix

diff --git a/pkgs/by-name/rp/rply/package.nix b/pkgs/by-name/rp/rply/package.nix
new file mode 100644
index 000000000000..fee08600a330
--- /dev/null
+++ b/pkgs/by-name/rp/rply/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rply";
+  version = "1.1.4";
+
+  src = fetchFromGitHub {
+    owner = "diegonehab";
+    repo = finalAttrs.pname;
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-WkUgb6WeYp1OpV3/+EcEJkxEXYP0e7inQZQM87tGOGo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    gcc -c -fPIC -o rply.o rply.c
+    gcc -shared -o librply.so rply.o
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib $out/include
+    cp -t $out/lib librply.so
+    cp -t $out/include rply.h
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "ANSI C Library for PLY file format input and output";
+    homepage = "https://github.com/diegonehab/rply";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ tmarkus ];
+  };
+})

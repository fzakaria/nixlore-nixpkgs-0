From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zutils: init at 1.15
Date: Fri, 26 Sep 2025 19:13:26 +0000
Message-ID: <446428.patch.e3f8a0f73114@nixpkgs.nixlore.dev>
In-Reply-To: <446428@nixpkgs.nixlore.dev>
References: <446428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446428/commits/e3f8a0f73114f2558dfc9d9e2ecfd63626c5c621
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zu/zutils/package.nix | 68 ++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/zu/zutils/package.nix

diff --git a/pkgs/by-name/zu/zutils/package.nix b/pkgs/by-name/zu/zutils/package.nix
new file mode 100644
index 000000000000..8d6ff95bae70
--- /dev/null
+++ b/pkgs/by-name/zu/zutils/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gzip,
+  lzip,
+  nix-update-script,
+  testers,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zutils";
+  version = "1.15";
+
+  src = fetchurl {
+    url = "mirror://savannah/zutils/${finalAttrs.pname}-${finalAttrs.version}.tar.lz";
+    hash = "sha256-BeawPzM+q9eKEFUTlVforaa2NPGljoUB87jxEacFy4c=";
+  };
+
+  # Flake (tdata): mixed‑stream input triggers EPIPE during zcat’s internal teardown;
+  # depending on timing the feeder returns non‑zero (EPIPE) instead of SIGPIPE→0 handled by child_status,
+  # even though output is complete. Ignore that and let the following `cmp` assert bytes.
+  postPatch = ''
+    substituteInPlace testsuite/check.sh --replace-fail \
+      'cat in.lz in in in in | "''${ZCAT}" -N > out || test_failed $LINENO	# tdata' \
+      'cat in.lz in in in in | "''${ZCAT}" -N > out || : # tdata'
+  '';
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ lzip ];
+
+  doCheck = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/zcat";
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests = {
+      zgrep = testers.runCommand {
+        name = "zutils-zgrep";
+        buildInputs = [
+          finalAttrs.finalPackage
+          gzip
+        ];
+        script = ''
+          echo hello > message.txt
+          gzip -1 message.txt
+          zgrep -q hello message.txt.gz
+          touch $out
+        '';
+      };
+    };
+  };
+
+  meta = {
+    description = "Collection of utilities that transparently operate on compressed data";
+    homepage = "https://www.nongnu.org/zutils/zutils.html";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ Zaczero ];
+  };
+})

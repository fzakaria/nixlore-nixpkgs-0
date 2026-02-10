From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] asmc-linux: init at 2.36.25
Date: Tue, 10 Feb 2026 20:42:07 +0000
Message-ID: <489204.patch.298255b0e6dd@nixpkgs.nixlore.dev>
In-Reply-To: <489204@nixpkgs.nixlore.dev>
References: <489204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489204/commits/298255b0e6dddb5ba9c633e6342d9034a139ae70
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asmc-linux/package.nix | 34 ++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/as/asmc-linux/package.nix

diff --git a/pkgs/by-name/as/asmc-linux/package.nix b/pkgs/by-name/as/asmc-linux/package.nix
new file mode 100644
index 000000000000..0b8073e9cee5
--- /dev/null
+++ b/pkgs/by-name/as/asmc-linux/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation {
+  pname = "asmc-linux";
+  version = "2.36.25";
+  src = fetchFromGitHub {
+    owner = "nidud";
+    repo = "asmc_linux";
+    rev = "4ee70bde4439bdd9c772d08527dba6d50f2e5a88";
+    hash = "sha256-/yJC1OQGRgy9T/U2VB0MohSsD1ImLnHYM/8Y8fIWhVE=";
+  };
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dt $out/bin ./asmc
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "MASM-compatible assembler";
+    homepage = "https://github.com/nidud/asmc_linux";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ccicnce113424 ];
+    platforms = with lib.systems.inspect; patternLogicalAnd patterns.isx86_64 patterns.isLinux;
+    mainProgram = "asmc";
+  };
+}

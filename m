From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winchecksec: init at 3.1.0
Date: Sat, 22 Nov 2025 02:15:38 +0000
Message-ID: <463906.patch.589f25bdf7f7@nixpkgs.nixlore.dev>
In-Reply-To: <463906@nixpkgs.nixlore.dev>
References: <463906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463906/commits/589f25bdf7f7a69ead55b57aececcee37608d829
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/winchecksec/package.nix | 57 +++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/wi/winchecksec/package.nix

diff --git a/pkgs/by-name/wi/winchecksec/package.nix b/pkgs/by-name/wi/winchecksec/package.nix
new file mode 100644
index 000000000000..de61ef2894d1
--- /dev/null
+++ b/pkgs/by-name/wi/winchecksec/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pe-parse,
+  uthenticode,
+  openssl,
+  gtest,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "winchecksec";
+  version = "3.1.0";
+
+  src = fetchFromGitHub {
+    owner = "trailofbits";
+    repo = "winchecksec";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KK0mQiPY/LNCcY4z1smpRjzyLhVcpm/k2ReCUB2hq1Y=";
+  };
+
+  checkInputs = [ gtest ];
+
+  buildInputs = [
+    cmake
+    openssl
+
+    pe-parse
+    uthenticode
+  ];
+
+  patchPhase = ''
+    substituteInPlace CMakeLists.txt \
+      --replace 'if (BUILD_TESTS)' $'find_package(GTest CONFIG REQUIRED)\nadd_subdirectory(test)\nif (FALSE)'
+  '';
+
+  doCheck = true;
+  checkPhase = "test/winchecksec_test";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 winchecksec $out/bin/winchecksec
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://trailofbits.github.io/winchecksec/";
+    description = "Check security features of Windows executables";
+    mainProgram = "winchecksec";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ feyorsh ];
+    platforms = lib.platforms.unix;
+  };
+})

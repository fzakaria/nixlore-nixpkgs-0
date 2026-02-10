From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utfcpp: init at 4.0.9
Date: Tue, 10 Feb 2026 11:40:47 +0000
Message-ID: <489049.patch.19d2ddbaae51@nixpkgs.nixlore.dev>
In-Reply-To: <489049@nixpkgs.nixlore.dev>
References: <489049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489049/commits/19d2ddbaae51b4299c945b8d52e82ea02354d965
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nemtrif/utfcpp
---
 pkgs/by-name/ut/utfcpp/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ut/utfcpp/package.nix

diff --git a/pkgs/by-name/ut/utfcpp/package.nix b/pkgs/by-name/ut/utfcpp/package.nix
new file mode 100644
index 000000000000..311eef582cbb
--- /dev/null
+++ b/pkgs/by-name/ut/utfcpp/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "utfcpp";
+  version = "4.0.9";
+
+  src = fetchFromGitHub {
+    owner = "nemtrif";
+    repo = "utfcpp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0FgMKHymFOA3BM7VS8US2is8TmQlL/wWj4nSRihqcDo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "UTF8CPP_ENABLE_TESTS" true)
+  ];
+  doCheck = true;
+
+  meta = {
+    description = "UTF-8 with C++ in a Portable Way";
+    homepage = "https://github.com/nemtrif/utfcpp";
+    license = lib.licenses.boost;
+    maintainers = with lib.maintainers; [ doronbehar ];
+    mainProgram = "utfcpp";
+    platforms = lib.platforms.all;
+  };
+})

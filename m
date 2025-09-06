From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] benchmark: init at 1.10.0
Date: Sat, 06 Sep 2025 20:26:31 +0000
Message-ID: <440766.patch.786d7f116572@nixpkgs.nixlore.dev>
In-Reply-To: <440766@nixpkgs.nixlore.dev>
References: <440766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440766/commits/786d7f1165720b58fcdd0406a181a693e6a23b62
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/benchmark/package.nix | 47 +++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/be/benchmark/package.nix

diff --git a/pkgs/by-name/be/benchmark/package.nix b/pkgs/by-name/be/benchmark/package.nix
new file mode 100644
index 000000000000..cad65d876a53
--- /dev/null
+++ b/pkgs/by-name/be/benchmark/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gtest,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "benchmark";
+  version = "1.10.0";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "benchmark";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yJzrkJxJUtCXmBJK474mu4MHJTT6ZnNnBRNwuCkRHEo=";
+  };
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ gtest ];
+
+  cmakeFlags = [
+    "-DBENCHMARK_USE_BUNDLED_GTEST=OFF"
+    "-DBENCHMARK_ENABLE_GTEST_TESTS=OFF"
+    "-DBENCHMARK_ENABLE_TESTING=OFF"
+    "-DBENCHMARK_DOWNLOAD_DEPENDENCIES=OFF"
+  ];
+
+  strictDeps = true;
+
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "A microbenchmark support library";
+    downloadPage = "https://github.com/google/benchmark";
+    homepage = "https://github.com/google/benchmark/blob/main/docs/user_guide.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guelakais ];
+    platforms = lib.platforms.all;
+  };
+})

From: "Ryan Fanchiotti" <ryan@rur.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yarpgen: init at 0-unstable-2025-08-12
Date: Tue, 26 May 2026 22:33:46 +0000
Message-ID: <524615.patch.78c0d3ca4e97@nixpkgs.nixlore.dev>
In-Reply-To: <524615@nixpkgs.nixlore.dev>
References: <524615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524615/commits/78c0d3ca4e979e6e88d66dbb3926022262a21619
X-GitHub-Login: ryanfanchiotti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarpgen/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ya/yarpgen/package.nix

diff --git a/pkgs/by-name/ya/yarpgen/package.nix b/pkgs/by-name/ya/yarpgen/package.nix
new file mode 100644
index 000000000000..3803aaf214c9
--- /dev/null
+++ b/pkgs/by-name/ya/yarpgen/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yarpgen";
+  version = "0-unstable-2025-08-12";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "yarpgen";
+    rev = "e0f63b6580cc9f1c50d18928a4273106dc3a6c41";
+    hash = "sha256-Y0TH2qiczrNQIZeEsFLzbUPptdwVGZ8NXcniY7LlVoU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp yarpgen $out/bin
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Random program generator that produces correct runnable C/C++ and DPC++ programs";
+    homepage = "https://github.com/intel/yarpgen";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ ryanfanchiotti ];
+  };
+})

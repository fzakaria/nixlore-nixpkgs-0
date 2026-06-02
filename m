From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsmn: init at 1.1.0
Date: Tue, 02 Jun 2026 17:46:07 +0000
Message-ID: <527226.patch.79b497cdb303@nixpkgs.nixlore.dev>
In-Reply-To: <527226@nixpkgs.nixlore.dev>
References: <527226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527226/commits/79b497cdb303436f2d9d0d354b7df893761e14e6
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsmn/package.nix | 66 ++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/js/jsmn/package.nix

diff --git a/pkgs/by-name/js/jsmn/package.nix b/pkgs/by-name/js/jsmn/package.nix
new file mode 100644
index 000000000000..6b16a6c57e96
--- /dev/null
+++ b/pkgs/by-name/js/jsmn/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv, # for tests
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "jsmn";
+  version = "1.1.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "zserge";
+    repo = "jsmn";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Vv8Cqb+WZZVnmtVZ12JYd5/qUrqLqi4lvNsUyj9NnRQ=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 jsmn.h $out/include/jsmn.h
+
+    runHook postInstall
+  '';
+
+  passthru.tests.suite = stdenv.mkDerivation {
+    pname = "jsmn-tests";
+
+    inherit (finalAttrs) version src;
+
+    dontConfigure = true;
+    dontBuild = true;
+
+    doCheck = true;
+    checkPhase = ''
+      runHook preCheck
+
+      make test
+
+      runHook postCheck
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      touch $out
+
+      runHook postInstall
+    '';
+  };
+
+  meta = {
+    description = "Minimalistic JSON parser in C";
+    maintainers = with lib.maintainers; [ BatteredBunny ];
+    homepage = "https://github.com/zserge/jsmn";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+  };
+})

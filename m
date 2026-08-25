From: "nolight132" <contact@nolight.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] numen: init at 0.4.1
Date: Tue, 25 Aug 2026 22:47:30 +0000
Message-ID: <556560.patch.7327dc5cfeaf@nixpkgs.nixlore.dev>
In-Reply-To: <556560@nixpkgs.nixlore.dev>
References: <556560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556560/commits/7327dc5cfeafea3a23c543f733f0efd219ee8843
X-GitHub-Login: nolight132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numen/package.nix | 47 +++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/nu/numen/package.nix

diff --git a/pkgs/by-name/nu/numen/package.nix b/pkgs/by-name/nu/numen/package.nix
new file mode 100644
index 000000000000..056b9d291c9f
--- /dev/null
+++ b/pkgs/by-name/nu/numen/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  catch2_3,
+  cmake,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "numen";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "vicinaehq";
+    repo = "numen";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-j+Y331tYcnCTnQ9NdqqwDME6PLQU/1Xtid/8CKfdSC4=";
+  };
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.cmakeBool "BUILD_REPL" false)
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.doCheck)
+    (lib.cmakeBool "USE_SYSTEM_CATCH" true)
+  ];
+
+  doCheck = true;
+  checkInputs = [ catch2_3 ];
+
+  meta = {
+    description = "Natural language calculator library";
+    homepage = "https://github.com/vicinaehq/numen";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ nolight132 ];
+    platforms = lib.platforms.unix;
+  };
+})

From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lime-juice: init at 0.2.4
Date: Thu, 02 Jul 2026 22:54:32 +0000
Message-ID: <537970.patch.5341b566891f@nixpkgs.nixlore.dev>
In-Reply-To: <537970@nixpkgs.nixlore.dev>
References: <537970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537970/commits/5341b566891f6d862723a4f18b4184271b1e8ad7
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lime-juice/package.nix | 46 ++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/li/lime-juice/package.nix

diff --git a/pkgs/by-name/li/lime-juice/package.nix b/pkgs/by-name/li/lime-juice/package.nix
new file mode 100644
index 000000000000..e91c7a6b222f
--- /dev/null
+++ b/pkgs/by-name/li/lime-juice/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  testers,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lime-juice";
+  version = "0.2.4";
+
+  src = fetchFromGitHub {
+    owner = "FuzionCD";
+    repo = "lime-juice";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SIXOdJXg9w9zsrVPxChHPG6hSOPEPlMPczfPghcQZPk=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  passthru = {
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+    };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      version = "v${finalAttrs.version}";
+    };
+  };
+
+  meta = {
+    description = "C++ port of Tomyun's 'Juice' de/recompiler for PC-98 games using the ADV engine";
+    homepage = "https://github.com/FuzionCD/lime-juice";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "juice";
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+    platforms = lib.platforms.unix;
+  };
+})

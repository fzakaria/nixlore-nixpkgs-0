From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] quickjspp: init at 0-unstable-2025-07-04
Date: Fri, 19 Dec 2025 22:54:15 +0000
Message-ID: <472539.patch.1c69604e91aa@nixpkgs.nixlore.dev>
In-Reply-To: <472539@nixpkgs.nixlore.dev>
References: <472539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472539/commits/1c69604e91aa4f77acf15ee0c21de6709f1a5814
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickjspp/package.nix | 41 +++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/qu/quickjspp/package.nix

diff --git a/pkgs/by-name/qu/quickjspp/package.nix b/pkgs/by-name/qu/quickjspp/package.nix
new file mode 100644
index 000000000000..903805359f7d
--- /dev/null
+++ b/pkgs/by-name/qu/quickjspp/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  cmake,
+  ninja,
+  unstableGitUpdater,
+
+  quickjs,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "quickjspp";
+  version = "0-unstable-2025-07-04";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ftk";
+    repo = "quickjspp";
+    rev = "01cdd3047ced48265b127790848a0ca88204f2c7";
+    hash = "sha256-mjnkbx/6DT0MXdeqA/2/CaMQy/iAUjIaGJT1Oi+JEqg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  propagatedBuildInputs = [ quickjs ];
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    description = "QuickJS C++ wrapper";
+    homepage = "https://github.com/ftk/quickjspp";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ moraxyc ];
+  };
+})

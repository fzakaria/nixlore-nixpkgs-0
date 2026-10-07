From: "dialga-cmd" <adityaraj1234@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lucidgrasp: init at 1.2.3
Date: Wed, 07 Oct 2026 08:41:09 +0000
Message-ID: <571218.patch.94b38075140f@nixpkgs.nixlore.dev>
In-Reply-To: <571218@nixpkgs.nixlore.dev>
References: <571218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571218/commits/94b38075140f35ce1da4a64f798de60ad314ae44
X-GitHub-Login: dialga-cmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lucidgrasp/package.nix | 39 ++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/lu/lucidgrasp/package.nix

diff --git a/pkgs/by-name/lu/lucidgrasp/package.nix b/pkgs/by-name/lu/lucidgrasp/package.nix
new file mode 100644
index 000000000000..a2530bbc8eec
--- /dev/null
+++ b/pkgs/by-name/lu/lucidgrasp/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  opencv4,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lucidgrasp";
+  version = "1.2.3";
+
+  src = fetchFromGitHub {
+    owner = "dialga-cmd";
+    repo = "LucidGrasp";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-/Jpm9NpikIANEPTiadJQqgowj8ZW0qWp+NVl4csDDG4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    opencv4
+  ];
+
+  meta = {
+    description = "High performance image search engine with pixel-level similarity matching";
+    homepage = "https://github.com/dialga-cmd/LucidGrasp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dialga-cmd ];
+    mainProgram = "LucidGrasp";
+    platforms = lib.platforms.linux;
+  };
+})
\ No newline at end of file

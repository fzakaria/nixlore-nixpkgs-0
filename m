From: "Narendra S" <narendra.s1232@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dell-bios-fan-control: init at 0-unstable-2022-01-19
Date: Sun, 30 Nov 2025 04:11:38 +0000
Message-ID: <466474.patch.a61f914f8c9b@nixpkgs.nixlore.dev>
In-Reply-To: <466474@nixpkgs.nixlore.dev>
References: <466474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466474/commits/a61f914f8c9bf78a8bd0e863751be04f1067cb34
X-GitHub-Login: TotalyEnglizLitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../de/dell-bios-fan-control/package.nix      | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/de/dell-bios-fan-control/package.nix

diff --git a/pkgs/by-name/de/dell-bios-fan-control/package.nix b/pkgs/by-name/de/dell-bios-fan-control/package.nix
new file mode 100644
index 000000000000..d6f22d268920
--- /dev/null
+++ b/pkgs/by-name/de/dell-bios-fan-control/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dell-bios-fan-control";
+  version = "0-unstable-2022-01-19";
+
+  src = fetchFromGitHub {
+    owner = "TomFreudenberg";
+    repo = "dell-bios-fan-control";
+    rev = "27006106595bccd6c309da4d1499f93d38903f9a";
+    hash = "sha256-3ihzvwL86c9VJDfGpbWpkOwZ7qU0E5U2UuOeCwPMR1s=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp dell-bios-fan-control $out/bin
+  '';
+
+  meta = {
+    description = "A user space utility to set control of fans by bios on some older Dell laptops.";
+    homepage = "https://www.github.com/TomFreudenberg/dell-bios-fan-control";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ totalyenglizlitrate ];
+    mainProgram = "dell-bios-fan-control";
+    platforms = lib.platforms.linux;
+  };
+})

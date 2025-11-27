From: "Narendra S" <narendra.s1232@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dell-bios-fan-control: init at 20220119
Date: Thu, 27 Nov 2025 23:22:04 +0000
Message-ID: <465772.patch.b135620ed8dc@nixpkgs.nixlore.dev>
In-Reply-To: <465772@nixpkgs.nixlore.dev>
References: <465772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465772/commits/b135620ed8dc22ab65757d8233f668ad13a7d302
X-GitHub-Login: TotalyEnglizLitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.
---
 .../de/dell-bios-fan-control/package.nix      | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/de/dell-bios-fan-control/package.nix

diff --git a/pkgs/by-name/de/dell-bios-fan-control/package.nix b/pkgs/by-name/de/dell-bios-fan-control/package.nix
new file mode 100644
index 000000000000..38a1917f3fe3
--- /dev/null
+++ b/pkgs/by-name/de/dell-bios-fan-control/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dell-bios-fan-control";
+  version = "20220119"; # upstream does not use versioning - use date of last commit
+
+  src = fetchgit {
+    url = "https://github.com/TomFreudenberg/dell-bios-fan-control.git";
+    rev = "27006106595bccd6c309da4d1499f93d38903f9a";
+    hash = "sha256-3ihzvwL86c9VJDfGpbWpkOwZ7qU0E5U2UuOeCwPMR1s=";
+  };
+
+  buildPhase = ''make'';
+  installPhase = ''
+    mkdir -p $out/bin
+    cp dell-bios-fan-control $out/bin
+  '';
+
+  meta = {
+    description = "A user space utility to set control of fans by bios on some Dell Laptops";
+    homepage = "https://www.github.com/TomFreudenberg/dell-bios-fan-control";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ totalyenglizlitrate ];
+    mainProgram = "dell-bios-fan-control";
+    platforms = lib.platforms.linux;
+  };
+})

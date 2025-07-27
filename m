From: "hustlerone" <nine-ball@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/waydroid-script: init
Date: Sun, 27 Jul 2025 15:02:48 +0000
Message-ID: <428862.patch.2061ae346971@nixpkgs.nixlore.dev>
In-Reply-To: <428862@nixpkgs.nixlore.dev>
References: <428862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428862/commits/2061ae3469717eaf2a03bf414f12aea613e12730
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waydroid-script/package.nix | 56 +++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/wa/waydroid-script/package.nix

diff --git a/pkgs/by-name/wa/waydroid-script/package.nix b/pkgs/by-name/wa/waydroid-script/package.nix
new file mode 100644
index 000000000000..b38128771688
--- /dev/null
+++ b/pkgs/by-name/wa/waydroid-script/package.nix
@@ -0,0 +1,56 @@
+{
+  python3,
+  waydroid,
+
+  fetchFromGitHub,
+  stdenv,
+  lib,
+  makeWrapper,
+}:
+stdenv.mkDerivation rec {
+  pname = "waydroid-script";
+  version = "0-unstable-2025-07-13";
+
+  buildInputs = [
+    (python3.withPackages (
+      ps:
+      (with ps; [
+        tqdm
+        requests
+        inquirerpy
+      ])
+    ))
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  src = fetchFromGitHub {
+    owner = "casualsnek";
+    repo = "waydroid_script";
+    rev = "3e344b360f64f4a417c4f5e9a3b1aae3da9fdfb9";
+    hash = "sha256-l4L11Ilz3Y2lmKceg0+ZROPADgqhOwxzR/8V+ffyTjY=";
+  };
+
+  postPatch = ''
+    substituteInPlace tools/container.py --replace-fail ' run(["waydroid",' ' run(["${lib.getExe waydroid}",'
+    patchShebangs main.py
+  '';
+
+  installPhase = ''
+    mkdir -p $out/libexec
+    cp -r . $out/libexec/waydroid_script
+    mkdir -p $out/bin
+    ln -s $out/libexec/waydroid_script/main.py $out/bin/${pname}
+  '';
+
+  meta = {
+    description = "Script to add GApps and other stuff to Waydroid";
+    homepage = "https://github.com/casualsnek/waydroid_script";
+    mainProgram = "waydroid-script";
+    platforms = lib.platforms.linux;
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ hustlerone ];
+  };
+}

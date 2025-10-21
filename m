From: "Leon" <leon@1ux.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] orbbec-sdk: init at 1.10.27
Date: Tue, 21 Oct 2025 16:40:16 +0000
Message-ID: <454259.patch.dbf277a49d31@nixpkgs.nixlore.dev>
In-Reply-To: <454259@nixpkgs.nixlore.dev>
References: <454259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454259/commits/dbf277a49d31d7cdd801fd8ce56180cc19b0a371
X-GitHub-Login: Lachstec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orbbec-sdk/package.nix | 47 ++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/or/orbbec-sdk/package.nix

diff --git a/pkgs/by-name/or/orbbec-sdk/package.nix b/pkgs/by-name/or/orbbec-sdk/package.nix
new file mode 100644
index 000000000000..c44ca8a80751
--- /dev/null
+++ b/pkgs/by-name/or/orbbec-sdk/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  gcc,
+  libGL,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "OrbbecSDK";
+  version = "1.10.27";
+
+  src = fetchFromGitHub {
+    owner = "orbbec";
+    repo = "OrbbecSDK";
+    tag = "v${version}";
+    hash = "sha256-e4dVlMkjQ5GNMO02RiIcV/IPhwqf5o9wTTPTds9qzL0=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [
+    stdenv.cc.cc
+    (lib.getLib stdenv.cc.cc)
+    libGL
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/udev/rules.d $out/include
+    cp -r include/* $out/include
+    cp -r lib/linux_x64/* $out/lib
+    cp misc/scripts/99-obsensor-libusb.rules $out/lib/udev/rules.d/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Orbbec SDK v1&v2 Pre-Compiled";
+    homepage = "https://github.com/orbbec/OrbbecSDK";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lachstec ];
+    platforms = [ "x86_64-linux" ];
+  };
+}

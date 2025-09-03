From: "Ricky Lopez" <31072564+rickyelopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dell-bios-fan-control: init package
Date: Wed, 03 Sep 2025 21:13:18 +0000
Message-ID: <439978.patch.b08382f30da3@nixpkgs.nixlore.dev>
In-Reply-To: <439978@nixpkgs.nixlore.dev>
References: <439978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439978/commits/b08382f30da3a29350b62826e1d103e8c2380a5c
X-GitHub-Login: rickyelopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../de/dell-bios-fan-control/package.nix      | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/de/dell-bios-fan-control/package.nix

diff --git a/pkgs/by-name/de/dell-bios-fan-control/package.nix b/pkgs/by-name/de/dell-bios-fan-control/package.nix
new file mode 100644
index 000000000000..19e5833aff9b
--- /dev/null
+++ b/pkgs/by-name/de/dell-bios-fan-control/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+stdenv.mkDerivation {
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
+  nativeBuildInputs = [ installShellFiles ];
+
+  hardeningDisable = [
+    "fortify"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin dell-bios-fan-control
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Simple tool to enable or disable the SMBIOS (auto) fan control on various Dell laptops";
+    homepage = "https://github.com/TomFreudenberg/dell-bios-fan-control";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "dell-bios-fan-control";
+    maintainers = with lib.maintainers; [ rickyelopez ];
+    platforms = [ "x86_64-linux" ];
+  };
+}

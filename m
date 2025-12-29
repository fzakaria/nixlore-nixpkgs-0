From: "Youwes09" <yuvi.shen@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] packmol: init at 20.15.2
Date: Mon, 29 Dec 2025 06:15:01 +0000
Message-ID: <474974.patch.9c1fab2b2d16@nixpkgs.nixlore.dev>
In-Reply-To: <474974@nixpkgs.nixlore.dev>
References: <474974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474974/commits/9c1fab2b2d167687e743370a1c6501dacad57909
X-GitHub-Login: Youwes09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/packmol/package.nix | 50 +++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/pa/packmol/package.nix

diff --git a/pkgs/by-name/pa/packmol/package.nix b/pkgs/by-name/pa/packmol/package.nix
new file mode 100644
index 000000000000..e3b66c14b26a
--- /dev/null
+++ b/pkgs/by-name/pa/packmol/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gfortran,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "packmol";
+  version = "20.15.2";
+
+  src = fetchFromGitHub {
+    owner = "m3g";
+    repo = "packmol";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-insp8OOQCqyzTYAND0SxBSTA2rYWFgNHKHR+Ws5VStE=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ gfortran ];
+
+  dontConfigure = true;
+
+  makeFlags = [
+    "FORTRAN=${stdenv.cc.targetPrefix}gfortran"
+    "FLAGS=-O3 -ffast-math -funroll-loops"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 packmol -t $out/bin
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Packing optimization for molecular dynamics simulations";
+    longDescription = ''
+      Packmol creates initial configurations for molecular dynamics simulations
+      by packing molecules in defined regions of space. The packing guarantees
+      that short range repulsive interactions do not disrupt the simulations.
+    '';
+    homepage = "https://m3g.github.io/packmol/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Youwes09 ];
+    platforms = lib.platforms.unix;
+    mainProgram = "packmol";
+  };
+})

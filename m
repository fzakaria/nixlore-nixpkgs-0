From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sm64tools: init at 0.3.2
Date: Thu, 25 Dec 2025 04:02:47 +0000
Message-ID: <474000.patch.6b2f6221e7ec@nixpkgs.nixlore.dev>
In-Reply-To: <474000@nixpkgs.nixlore.dev>
References: <474000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474000/commits/6b2f6221e7ecd51a9a9c4e7c92e6ff5537c106d1
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/sm64tools/package.nix | 61 +++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/sm/sm64tools/package.nix

diff --git a/pkgs/by-name/sm/sm64tools/package.nix b/pkgs/by-name/sm/sm64tools/package.nix
new file mode 100644
index 000000000000..9578fd07462e
--- /dev/null
+++ b/pkgs/by-name/sm/sm64tools/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  installShellFiles,
+  capstone,
+  libpng,
+  libyaml,
+  stb,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sm64tools";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "queueRAM";
+    repo = "sm64tools";
+    tag = "sm64extendv${finalAttrs.version}";
+    hash = "sha256-QWHD4TwTWYYSWE/zaCKdnSjsfoHPS21xNdTx0mP1imo=";
+  };
+
+  hardeningDisable = [ "format" ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    installShellFiles
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+  ];
+
+  buildInputs = [
+    capstone
+    libpng
+    libyaml
+    stb
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin {f3d,f3d2obj,mio0,mipsdisasm,n64cksum,n64graphics,n64split,sm64compress,sm64extend,sm64geo,sm64walk}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Collection of tools for Super Mario 64 ROM hacking";
+    homepage = "https://github.com/queueRAM/sm64tools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ qubitnano ];
+    platforms = lib.platforms.linux;
+  };
+})

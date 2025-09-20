From: "Lalit Yalamanchili" <lalit.yalamanchili@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] helium: init at 0.4.6.1
Date: Sat, 20 Sep 2025 09:43:07 +0000
Message-ID: <444577.patch.4c9a64c42526@nixpkgs.nixlore.dev>
In-Reply-To: <444577@nixpkgs.nixlore.dev>
References: <444577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444577/commits/4c9a64c425265653090828a74b3a8addf47d40cf
X-GitHub-Login: lalityalamanchili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  6 ++++
 pkgs/by-name/he/helium/package.nix | 57 ++++++++++++++++++++++++++++++
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/he/helium/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 465a7f392869..60bc5b444b55 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14225,6 +14225,12 @@
     githubId = 55911173;
     name = "Gwendolyn Quasebarth";
   };
+  lalit64 = {
+    email = "lalit.yalamanchili@gmail.com";
+    github = "lalit64";
+    githubId = 79628080;
+    name = "Lalit Yalamanchili";
+  };
   lamarios = {
     matrix = "@lamarios:matrix.org";
     github = "lamarios";
diff --git a/pkgs/by-name/he/helium/package.nix b/pkgs/by-name/he/helium/package.nix
new file mode 100644
index 000000000000..9fd5d4ee8b37
--- /dev/null
+++ b/pkgs/by-name/he/helium/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+  ...
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "helium";
+  version = "0.4.6.1";
+
+  src =
+    {
+      aarch64-darwin = fetchurl {
+        name = "helium_0.4.6.1_arm64-macos.dmg";
+        url = "https://github.com/imputnet/helium-macos/releases/download/0.4.6.1/helium_${finalAttrs.version}_arm64-macos.dmg";
+        hash = "sha256-K9fnxc5sDAiDj008IzwLI4BBI5mrfz3FpuECF2s+5pw=";
+      };
+      x86_64-darwin = fetchurl {
+        name = "helium_0.4.6.1_x86_64-macos.dmg";
+        url = "https://github.com/imputnet/helium-macos/releases/download/0.4.6.1/helium_${finalAttrs.version}_x86_64-macos.dmg";
+        hash = "sha256-VjhIMQBnagSQArmsF77bO2PwYZWzGOagBL134bUW6e4=";
+      };
+    }
+    .${stdenvNoCC.system} or (throw "helium: ${stdenvNoCC.system} is unsupported.");
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = "Helium.app";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications/Helium.app
+    cp -R . $out/Applications/Helium.app
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Private, fast, and honest web browser based on Chromium";
+    homepage = "https://helium.computer/";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      lalit64
+    ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+  };
+})

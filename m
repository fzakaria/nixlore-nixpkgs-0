From: "Joanes Grandjean" <jo@swissisland.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] octobot: created in pkgs/by-name
Date: Thu, 02 Apr 2026 10:03:16 +0000
Message-ID: <505971.patch.f6a32acf387c@nixpkgs.nixlore.dev>
In-Reply-To: <505971@nixpkgs.nixlore.dev>
References: <505971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505971/commits/f6a32acf387ce38a70fd28f299e5df5470c27e88
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  5 +++
 pkgs/by-name/oc/octobot/package.nix | 57 +++++++++++++++++++++++++++++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/oc/octobot/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7401acb68b2b..0a2f7d643900 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9980,6 +9980,11 @@
     githubId = 13297896;
     name = "David Isaksson";
   };
+  grandjeanlab = {
+    github = "grandjeanlab";
+    githubId = 22633767;
+    name = "Grandjean";
+  };
   gravndal = {
     email = "gaute.ravndal+nixos@gmail.com";
     github = "gravndal";
diff --git a/pkgs/by-name/oc/octobot/package.nix b/pkgs/by-name/oc/octobot/package.nix
new file mode 100644
index 000000000000..996ca34e5a6a
--- /dev/null
+++ b/pkgs/by-name/oc/octobot/package.nix
@@ -0,0 +1,57 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  autoPatchelfHook,
+  zlib,
+  openssl,
+}: let
+  # Architecture-specific configuration
+  archConfig =
+    if stdenv.hostPlatform.isAarch64
+    then {
+      arch = "arm64";
+      sha256 = "02gjj65pn4yc3nxvj0w71466q17an4bfmd4nq3m1ca9r2cgkpbwy";
+    }
+    else if stdenv.hostPlatform.isx86_64
+    then {
+      arch = "x64";
+      sha256 = "nDXWD1jzJtsFT+W8EAs3k+17s/15ZtgDbNqA2Pe2Ed4=";
+    }
+    else throw "Unsupported architecture: ${stdenv.hostPlatform.system}";
+in
+  stdenv.mkDerivation (finalAttrs: {
+    pname = "OctoBot";
+    version = "2.1.1";
+
+    src = fetchurl {
+      url = "https://github.com/Drakkar-Software/${finalAttrs.pname}/releases/download/${finalAttrs.version}/${finalAttrs.pname}_linux_${archConfig.arch}";
+      sha256 = archConfig.sha256;
+    };
+
+    dontUnpack = true;
+
+    nativeBuildInputs = [
+      autoPatchelfHook # Automatically setup the loader, and do the magic
+    ];
+
+    buildInputs = [
+      openssl # <- provides libssl + libcrypto
+      zlib # <- your dependency
+    ];
+    installPhase = ''
+      ls $src
+      mkdir -p $out/bin
+      cp $src $out/bin/${finalAttrs.pname}
+      chmod +x $out/bin/${finalAttrs.pname}
+    '';
+
+    meta = {
+      changelog = "https://github.com/Drakkar-Software/OctoBot/blob/v${finalAttrs.version}/CHANGELOG.md";
+      description = "Octobot is a powerful open-source cryptocurrency trading robot.";
+      homepage = "https://www.octobot.cloud";
+      license = lib.licenses.gpl3;
+      mainProgram = "OctoBot";
+      platforms = ["x86_64-linux" "aarch64-linux"];
+    };
+  })

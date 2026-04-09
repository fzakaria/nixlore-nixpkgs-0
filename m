From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] littlesnitch: init at 1.0.0.1
Date: Thu, 09 Apr 2026 00:35:55 +0000
Message-ID: <508136.patch.56763775ef27@nixpkgs.nixlore.dev>
In-Reply-To: <508136@nixpkgs.nixlore.dev>
References: <508136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508136/commits/56763775ef272c6d43264bc61d6f9f5edf5ad843
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                         |  7 +++
 pkgs/by-name/li/littlesnitch/package.nix | 61 ++++++++++++++++++++++++
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/li/littlesnitch/package.nix

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 416891232e84..0d1b9e4bf356 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1172,6 +1172,13 @@ lib.mapAttrs mkLicense (
       redistributable = true;
     };
 
+    obdevProprietaryFreeware = {
+      fullName = "Little Snitch for Linux daemon and command line tool — Proprietary Freeware License";
+      url = "https://obdev.at/products/littlesnitch-linux/license.html";
+      free = false;
+      redistributable = true;
+    };
+
     obsidian = {
       fullName = "Obsidian End User Agreement";
       url = "https://obsidian.md/eula";
diff --git a/pkgs/by-name/li/littlesnitch/package.nix b/pkgs/by-name/li/littlesnitch/package.nix
new file mode 100644
index 000000000000..568b85344a8d
--- /dev/null
+++ b/pkgs/by-name/li/littlesnitch/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  zstd,
+  autoPatchelfHook,
+  pam,
+  sqlite,
+}:
+
+let
+  hash =
+    {
+      x86_64-linux = "sha256-Emx87E14sNDXfDD46Fy5jscKBeoVGG6+aGlBvJiTx24=";
+      aarch64-linux = "sha256-wPwsROSrNyaFcANDEpLrlg+EUFTwMsHNo7XygL/oxAo=";
+    }
+    .${stdenv.hostPlatform.system} or (throw "unsupported system");
+in
+stdenv.mkDerivation {
+  pname = "littlesnitch";
+  version = "1.0.0.1";
+
+  src = fetchzip {
+    url = "https://obdev.at/downloads/littlesnitch-linux/littlesnitch-1.0.0-1-${
+      if stdenv.hostPlatform.isx86_64 then "x86_64" else "aarch64"
+    }.pkg.tar.zst";
+    nativeBuildInputs = [ zstd ];
+    stripRoot = false;
+    inherit hash;
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [
+    stdenv.cc.cc
+    pam
+    sqlite
+  ];
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir "$out"
+    mv usr/* "$out"
+    substituteInPlace "$out/lib/systemd/system/littlesnitch.service" --replace-fail "/usr/bin" "$out/bin"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Application firewall";
+    homepage = "https://obdev.at/products/littlesnitch-linux/index.html";
+    changelog = "https://obdev.at/products/littlesnitch-linux/download.html";
+    license = lib.licenses.obdevProprietaryFreeware;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+}

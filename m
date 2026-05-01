From: =?utf-8?q?=E5=B1=B1=E4=B8=8B?= <git@yamashit.ax>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unclack: init at 1.3.0
Date: Fri, 01 May 2026 23:25:48 +0000
Message-ID: <515659.patch.259b368cb613@nixpkgs.nixlore.dev>
In-Reply-To: <515659@nixpkgs.nixlore.dev>
References: <515659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515659/commits/259b368cb613ca68afb32286cb7e7606ead09e99
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unclack/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/un/unclack/package.nix

diff --git a/pkgs/by-name/un/unclack/package.nix b/pkgs/by-name/un/unclack/package.nix
new file mode 100644
index 000000000000..539812a63e24
--- /dev/null
+++ b/pkgs/by-name/un/unclack/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  lib,
+  undmg,
+  fetchurl,
+}:
+stdenv.mkDerivation rec {
+  pname = "Unclack";
+  version = "1.3.0";
+
+  src = fetchurl {
+    name = "Unclack.dmg";
+    url = "https://unclack.app/app/${version}/Unclack.dmg";
+    hash = "sha256-aNmpbNO31thcty4rQUzQl7KHzDbSdcjJB49zdmx4Kjs=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    cp -R Unclack.app $out/Applications
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Unclack is the small but mighty Mac utility that mutes your microphone while you type.";
+    homepage = "https://unclack.app";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "Unclack.app";
+    maintainers = with lib.maintainers; [ yamashitax ];
+    platforms = lib.platforms.darwin;
+  };
+}

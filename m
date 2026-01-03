From: "Valyn Tyler" <git@valyntyler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qb-web: init
Date: Sat, 03 Jan 2026 12:45:36 +0000
Message-ID: <476580.patch.f2e1d9662391@nixpkgs.nixlore.dev>
In-Reply-To: <476580@nixpkgs.nixlore.dev>
References: <476580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476580/commits/f2e1d966239109a1fbc6c41557f3de9efcd1156a
X-GitHub-Login: valyntyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qb-web/package.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/qb/qb-web/package.nix

diff --git a/pkgs/by-name/qb/qb-web/package.nix b/pkgs/by-name/qb/qb-web/package.nix
new file mode 100644
index 000000000000..d93185fc4d30
--- /dev/null
+++ b/pkgs/by-name/qb/qb-web/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qb-web";
+  version = "nightly-20230513";
+
+  src = fetchzip {
+    url = "https://github.com/CzBiX/qb-web/releases/download/nightly-20230513/qb-web-nightly-20230513.zip";
+    sha256 = "sha256-fcH1K0aaCRQivcza3RKuoTo5Mjqi3Kgmt++CHkrneH0=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/qb-web
+    cp -r . $out/share/qb-web
+    echo "${finalAttrs.version}" > $out/share/qb-web/version.txt
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A qBittorrent Web UI, written in TypeScript + Vue.js";
+    homepage = "https://github.com/CzBiX/qb-web";
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ valyntyler ];
+  };
+})

From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-rules-dat: init at 202606122311
Date: Thu, 18 Jun 2026 14:10:30 +0000
Message-ID: <532994.patch.8145e4bed0a0@nixpkgs.nixlore.dev>
In-Reply-To: <532994@nixpkgs.nixlore.dev>
References: <532994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532994/commits/8145e4bed0a0870349033e148a4657e813cbdaeb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 235e50ae509c409bb9b0e72f2ed8538ab3be555c)
---
 pkgs/by-name/v2/v2ray-rules-dat/package.nix | 37 +++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/v2/v2ray-rules-dat/package.nix

diff --git a/pkgs/by-name/v2/v2ray-rules-dat/package.nix b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
new file mode 100644
index 000000000000..d4acb4684de6
--- /dev/null
+++ b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
@@ -0,0 +1,37 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  lib,
+}:
+let
+  version = "202606122311";
+
+  geoipDat = fetchurl {
+    url = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/${version}/geoip.dat";
+    hash = "sha256-iGGpeUaWtIH7AEPueCssQOgL/Ia7nkLFvWnAj1SDsbU=";
+  };
+
+  geositeDat = fetchurl {
+    url = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/${version}/geosite.dat";
+    hash = "sha256-/c/3OjfALveNnHS9NxonTeOiZyud6U/X4WHrGZSOs7Q=";
+  };
+in
+stdenvNoCC.mkDerivation {
+  pname = "v2ray-rules-dat";
+  inherit version;
+  __structuredAttrs = true;
+  strictDeps = true;
+  dontUnpack = true;
+
+  installPhase = ''
+    install -Dm444 ${geoipDat} $out/share/v2ray/geoip.dat
+    install -Dm444 ${geositeDat} $out/share/v2ray/geosite.dat
+  '';
+
+  meta = {
+    description = "Enhanced edition of V2Ray rules dat files";
+    homepage = "https://github.com/Loyalsoldier/v2ray-rules-dat";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ nix-julia ];
+  };
+}

From: "Burfeind, Jan-Niklas" <jan-niklas.burfeind@sennheiser.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zscaler-cacert: init at 2025-02-02
Date: Sat, 27 Dec 2025 21:57:08 +0000
Message-ID: <474641.patch.64fee66fbda5@nixpkgs.nixlore.dev>
In-Reply-To: <474641@nixpkgs.nixlore.dev>
References: <474641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474641/commits/64fee66fbda57ea6c196be2423ccec3c43f58d6c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b976ef503f345b8dd042b6b2dae1ad39f0a79ca0)
---
 pkgs/by-name/zs/zscaler-cacert/package.nix | 36 ++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/zs/zscaler-cacert/package.nix

diff --git a/pkgs/by-name/zs/zscaler-cacert/package.nix b/pkgs/by-name/zs/zscaler-cacert/package.nix
new file mode 100644
index 000000000000..1554b46e03d3
--- /dev/null
+++ b/pkgs/by-name/zs/zscaler-cacert/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "zscaler-cacert";
+
+  # check it on the DHL keyserver homepage ('validity period')
+  # and using openssl:
+  # openssl x509 -startdate -noout -in ZscalerRootCertificate-2048-SHA256.crt
+
+  version = "0-unstable-2025-02-02";
+
+  src = fetchurl {
+    url = "https://keyserver.dhl.com/pki/X3/ZscalerRootCertificate-2048-SHA256.crt";
+    hash = "sha256-HrQ7am1IteSP1O3mz3weay1NQG8aj3EUt1ZjYRbOEQA=";
+  };
+
+  dontUnpack = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    install -Dm644 $src $out/etc/ssl/certs/zscaler-ca.crt
+  '';
+
+  meta = {
+    description = "ZScaler Root CA certificate";
+    homepage = "https://keyserver.dhl.com/certificates";
+    license = lib.licenses.publicDomain;
+    maintainers = with lib.maintainers; [ aiyion ];
+    platforms = lib.platforms.all;
+  };
+}

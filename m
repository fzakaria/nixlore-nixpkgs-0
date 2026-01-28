From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apacheHttpdPackages.mod_authnz_external: init at 3.3.3
Date: Wed, 28 Jan 2026 09:48:34 +0000
Message-ID: <484672.patch.e0453dc4bded@nixpkgs.nixlore.dev>
In-Reply-To: <484672@nixpkgs.nixlore.dev>
References: <484672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484672/commits/e0453dc4bdedfa2f3262720752cce8a8a7b1e2a9
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mod-authnz-external/default.nix           | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/servers/http/apache-modules/mod-authnz-external/default.nix

diff --git a/pkgs/servers/http/apache-modules/mod-authnz-external/default.nix b/pkgs/servers/http/apache-modules/mod-authnz-external/default.nix
new file mode 100644
index 000000000000..bb55b3d43613
--- /dev/null
+++ b/pkgs/servers/http/apache-modules/mod-authnz-external/default.nix
@@ -0,0 +1,55 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+
+  apacheHttpd,
+  apr,
+  aprutil,
+  autoPatchelfHook,
+  openldap,
+  openssl,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mod-authnz-external";
+  version = "3.3.3";
+
+  src = fetchFromGitHub {
+    owner = "phokz";
+    repo = "mod-auth-external";
+    tag = "mod_authnz_external-${finalAttrs.version}";
+    hash = "sha256-6khXrkZMR4a94W9/HGF3XGM3JyhGiFp6Actj6UqO0Ak=";
+  };
+
+  configureFlags = [ "--with-apxs2=${lib.getDev apacheHttpd}/bin/apxs" ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    pkg-config
+  ];
+  buildInputs = [
+    apacheHttpd
+    apr
+    aprutil
+    openldap
+    openssl
+  ];
+
+  installPhase = ''
+    mkdir -p $out/modules
+    cp ./.libs/* $out/modules
+  '';
+
+  meta = {
+    description = "External Authentication Module for Apache HTTP Server";
+    homepage = "https://github.com/phokz/mod-auth-external";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      de11n
+      despsyched
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9367873dca2..c1001e43e8ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8406,6 +8406,7 @@ with pkgs;
     {
       inherit apacheHttpd;
       mod_auth_mellon = callPackage ../servers/http/apache-modules/mod_auth_mellon { };
+      mod_authnz_external = callPackage ../servers/http/apache-modules/mod-authnz-external { };
       mod_ca = callPackage ../servers/http/apache-modules/mod_ca { };
       mod_crl = callPackage ../servers/http/apache-modules/mod_crl { };
       mod_cspnonce = callPackage ../servers/http/apache-modules/mod_cspnonce { };

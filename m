From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apacheHttpdPackages.mod_authz_unixgroup: init at 1.2.0
Date: Wed, 28 Jan 2026 09:48:35 +0000
Message-ID: <484672.patch.acf460d2394e@nixpkgs.nixlore.dev>
In-Reply-To: <484672@nixpkgs.nixlore.dev>
References: <484672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484672/commits/acf460d2394e157764fff0e5383eab922978bae9
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mod-authz-unixgroup/default.nix           | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/servers/http/apache-modules/mod-authz-unixgroup/default.nix

diff --git a/pkgs/servers/http/apache-modules/mod-authz-unixgroup/default.nix b/pkgs/servers/http/apache-modules/mod-authz-unixgroup/default.nix
new file mode 100644
index 000000000000..1e268e1c167b
--- /dev/null
+++ b/pkgs/servers/http/apache-modules/mod-authz-unixgroup/default.nix
@@ -0,0 +1,57 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+
+  apacheHttpd,
+  apr,
+  aprutil,
+  autoPatchelfHook,
+  libbsd,
+  openldap,
+  openssl,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mod-authz-unixgroup";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "phokz";
+    repo = "mod-auth-external";
+    tag = "mod_authz_unixgroup-${finalAttrs.version}";
+    hash = "sha256-hX7ovar83rnNd4UoEzlBwvEyD7jB8oj1TPVlMWurmbo=";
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
+    libbsd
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
+    description = "Unix group access control modules for Apache";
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
index c1001e43e8ae..6ef0c478fcf0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8407,6 +8407,7 @@ with pkgs;
       inherit apacheHttpd;
       mod_auth_mellon = callPackage ../servers/http/apache-modules/mod_auth_mellon { };
       mod_authnz_external = callPackage ../servers/http/apache-modules/mod-authnz-external { };
+      mod_authz_unixgroup = callPackage ../servers/http/apache-modules/mod-authz-unixgroup { };
       mod_ca = callPackage ../servers/http/apache-modules/mod_ca { };
       mod_crl = callPackage ../servers/http/apache-modules/mod_crl { };
       mod_cspnonce = callPackage ../servers/http/apache-modules/mod_cspnonce { };

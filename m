From: "Jeffery Oo" <oojefferywm@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] keycloak.plugins.keycloak-config-cli: init at 6.4.0
Date: Tue, 27 Jan 2026 19:28:29 +0000
Message-ID: <484481.patch.38471f0fc611@nixpkgs.nixlore.dev>
In-Reply-To: <484481@nixpkgs.nixlore.dev>
References: <484481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484481/commits/38471f0fc61179315c5ac25648a184cebe13bd60
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 748379eb11d74561c575af000e28b02588ebf9d5)
---
 pkgs/by-name/ke/keycloak/all-plugins.nix      |  2 +-
 .../keycloak/keycloak-config-cli/default.nix  | 37 +++++++++++++++++++
 pkgs/by-name/ke/keycloak/package.nix          |  2 +
 3 files changed, 40 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ke/keycloak/keycloak-config-cli/default.nix

diff --git a/pkgs/by-name/ke/keycloak/all-plugins.nix b/pkgs/by-name/ke/keycloak/all-plugins.nix
index acce6add7b7a..96e6e248fd96 100644
--- a/pkgs/by-name/ke/keycloak/all-plugins.nix
+++ b/pkgs/by-name/ke/keycloak/all-plugins.nix
@@ -4,9 +4,9 @@
   junixsocket-common,
   junixsocket-native-common,
 }:
-
 {
   keycloak-2fa-sms-authenticator = callPackage ./keycloak-2fa-sms-authenticator { };
+  keycloak-config-cli = callPackage ./keycloak-config-cli { };
   keycloak-discord = callPackage ./keycloak-discord { };
   keycloak-enforce-mfa-authenticator = callPackage ./keycloak-enforce-mfa-authenticator { };
   keycloak-magic-link = callPackage ./keycloak-magic-link { };
diff --git a/pkgs/by-name/ke/keycloak/keycloak-config-cli/default.nix b/pkgs/by-name/ke/keycloak/keycloak-config-cli/default.nix
new file mode 100644
index 000000000000..61f6c1806a0f
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak/keycloak-config-cli/default.nix
@@ -0,0 +1,37 @@
+{
+  maven,
+  lib,
+  fetchFromGitHub,
+}:
+maven.buildMavenPackage rec {
+  pname = "keycloak-config-cli";
+  version = "6.4.0";
+
+  src = fetchFromGitHub {
+    owner = "adorsys";
+    repo = "keycloak-config-cli";
+    tag = "v${version}";
+    hash = "sha256-Vg56Dz9U0eAJw+7u90MSZWmMIZttWYGXAwsXZsEfTj8=";
+  };
+
+  mvnHash = "sha256-tdh8hRqGXI3zuwy55dC3La9dm2naqeCEZT4qcw37iDI=";
+
+  # Tests use MockServer which needs to bind to a local port
+  __darwinAllowLocalNetworking = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 target/keycloak-config-cli.jar "$out/keycloak-config-cli.jar"
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/adorsys/keycloak-config-cli/";
+    description = "Import YAML/JSON-formatted configuration files into Keycloak";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      jefferyoo
+      anish
+    ];
+  };
+}
diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index d435dcd1596c..b830d8b81a18 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -102,6 +102,8 @@ stdenv.mkDerivation (finalAttrs: {
       nickcao
       leona
       anish
+      krit
+      jefferyoo
     ];
   };
 })

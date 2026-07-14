From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keycloak.plugins.keycloak-home-idp-discovery: init at 26.2.1
Date: Tue, 14 Jul 2026 08:29:32 +0000
Message-ID: <541731.patch.c72226733c37@nixpkgs.nixlore.dev>
In-Reply-To: <541731@nixpkgs.nixlore.dev>
References: <541731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541731/commits/c72226733c3715898724946e20816d3df8936b46
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ke/keycloak/all-plugins.nix      |  1 +
 .../keycloak-home-idp-discovery/default.nix   | 41 +++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ke/keycloak/keycloak-home-idp-discovery/default.nix

diff --git a/pkgs/by-name/ke/keycloak/all-plugins.nix b/pkgs/by-name/ke/keycloak/all-plugins.nix
index 5e36541557b5..e401c60749be 100644
--- a/pkgs/by-name/ke/keycloak/all-plugins.nix
+++ b/pkgs/by-name/ke/keycloak/all-plugins.nix
@@ -8,6 +8,7 @@
   keycloak-2fa-sms-authenticator = callPackage ./keycloak-2fa-sms-authenticator { };
   keycloak-discord = callPackage ./keycloak-discord { };
   keycloak-enforce-mfa-authenticator = callPackage ./keycloak-enforce-mfa-authenticator { };
+  keycloak-home-idp-discovery = callPackage ./keycloak-home-idp-discovery { };
   keycloak-magic-link = callPackage ./keycloak-magic-link { };
   keycloak-metrics-spi = callPackage ./keycloak-metrics-spi { };
   keycloak-orgs = callPackage ./keycloak-orgs { };
diff --git a/pkgs/by-name/ke/keycloak/keycloak-home-idp-discovery/default.nix b/pkgs/by-name/ke/keycloak/keycloak-home-idp-discovery/default.nix
new file mode 100644
index 000000000000..7cd29ceaaeaf
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak/keycloak-home-idp-discovery/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  maven,
+  nix-update-script,
+}:
+maven.buildMavenPackage (finalAttrs: {
+  pname = "keycloak-home-idp-discovery";
+  version = "26.2.1";
+
+  src = fetchFromGitHub {
+    owner = "sventorben";
+    repo = "keycloak-home-idp-discovery";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4zZVDl50LOYv6OeBsBevxM9u3PNQPrn4ZxSNTa8dN7M=";
+  };
+
+  mvnHash = "sha256-+Urd07v2mYQjPCGAP4OnJr/dE/lmLrq8M7RAEdhyX3Y=";
+
+  # e2e tests need docker (testcontainers/selenium)
+  mvnParameters = "-DskipTests";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 -t "$out" target/keycloak-home-idp-discovery.jar
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/sventorben/keycloak-home-idp-discovery";
+    changelog = "https://github.com/sventorben/keycloak-home-idp-discovery/releases/tag/v${finalAttrs.version}";
+    description = "Keycloak authenticator to redirect users to their home identity provider by email domain";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anish ];
+  };
+})

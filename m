From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] keycloak.plugins.keycloak-remember-me-authenticator: init at 1.0.0
Date: Thu, 18 Dec 2025 23:39:42 +0000
Message-ID: <472219.patch.447c9962b3ca@nixpkgs.nixlore.dev>
In-Reply-To: <472219@nixpkgs.nixlore.dev>
References: <472219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472219/commits/447c9962b3ca345a21c05856ee79ed3bee02e017
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak/all-plugins.nix      |  1 +
 .../default.nix                               | 31 +++++++++++++++++++
 pkgs/by-name/ke/keycloak/package.nix          |  1 +
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix

diff --git a/pkgs/by-name/ke/keycloak/all-plugins.nix b/pkgs/by-name/ke/keycloak/all-plugins.nix
index 3ba14493b231..29c1e54c0108 100644
--- a/pkgs/by-name/ke/keycloak/all-plugins.nix
+++ b/pkgs/by-name/ke/keycloak/all-plugins.nix
@@ -7,6 +7,7 @@
   keycloak-magic-link = callPackage ./keycloak-magic-link { };
   keycloak-metrics-spi = callPackage ./keycloak-metrics-spi { };
   keycloak-restrict-client-auth = callPackage ./keycloak-restrict-client-auth { };
+  keycloak-remember-me-authenticator = callPackage ./keycloak-remember-me-authenticator { };
 
   # These could theoretically be used by something other than Keycloak, but
   # there are no other quarkus apps in nixpkgs (as of 2023-08-21)
diff --git a/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix b/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix
new file mode 100644
index 000000000000..a0e810f7ade2
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix
@@ -0,0 +1,31 @@
+{
+  maven,
+  lib,
+  fetchFromGitHub,
+}:
+maven.buildMavenPackage rec {
+  pname = "keycloak-remember-me-authenticator";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Herdo";
+    repo = "keycloak-remember-me-authenticator";
+    rev = "v${version}";
+    hash = "sha256-zIFWbv02wbf3D6Weyc8N4YM+fFFxnve0ti5yS52KN3c=";
+  };
+
+  mvnHash = "sha256-9wvBTA9RYPJz9zeimo4tmEjoHfKVGtPPAdNTe5BKdOs=";
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 -t "$out" target/keycloak-remember-me-authenticator-${version}.jar
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/Herdo/keycloak-remember-me-authenticator";
+    description = "Custom authenticator for remembering the user logging in, even if no \"Remember me\" flag is set";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anish ];
+  };
+}
diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index 29db708044c2..c6e0f3f5bf98 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -101,6 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
       talyz
       nickcao
       leona
+      anish
     ];
   };
 })

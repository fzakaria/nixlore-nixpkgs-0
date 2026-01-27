From: "Krit Dass" <dasskrit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] keycloak.plugins.keycloak-secrets-vault-provider: init at 1.0.0
Date: Tue, 27 Jan 2026 19:28:27 +0000
Message-ID: <484481.patch.6a207961aa37@nixpkgs.nixlore.dev>
In-Reply-To: <484481@nixpkgs.nixlore.dev>
References: <484481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484481/commits/6a207961aa37e7bb589abacc7b45c3e9454fa8dd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fff8d1accd520bb509a434807fd1b23fe95759a0)
---
 .../default.nix                               | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix

diff --git a/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix b/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix
new file mode 100644
index 000000000000..dec3efe0ac68
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix
@@ -0,0 +1,33 @@
+{
+  maven,
+  lib,
+  fetchFromGitHub,
+}:
+maven.buildMavenPackage rec {
+  pname = "keycloak-secrets-vault-provider";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Nordix";
+    repo = "keycloak-secrets-vault-provider";
+    tag = "v${version}";
+    hash = "sha256-7ttjTm3D+dDiw+00pK4yvDFNCuXFmapPKnOY7vfa2Ac=";
+  };
+
+  mvnHash = "sha256-AJwt6JnNAffXzazWI2fIUMp5j/Fm5LRhO31bOUOl7g0=";
+
+  mvnParameters = "-Dmaven.test.skip";
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 target/secrets-provider-${version}.jar $out/share/java/keycloak/keycloak-secrets-vault-provider.jar
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/Nordix/keycloak-secrets-vault-provider";
+    description = "Keycloak Vault SPI provider for OpenBao and HashiCorp Vault";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ krit ];
+  };
+}

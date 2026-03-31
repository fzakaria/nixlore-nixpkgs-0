From: "Vitor Pavan" <vipavani@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloak-config-cli: refactor: move to pkgs/by-name
Date: Tue, 31 Mar 2026 12:27:11 +0000
Message-ID: <505335.patch.493234620130@nixpkgs.nixlore.dev>
In-Reply-To: <505335@nixpkgs.nixlore.dev>
References: <505335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505335/commits/4932346201308917ecbbb7087323a83fcdb45eeb
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bcb5c2b5f80b0bd65bfe05aedaaf3c4d86a4f116)
---
 .../ke/keycloak-config-cli/package.nix        | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ke/keycloak-config-cli/package.nix

diff --git a/pkgs/by-name/ke/keycloak-config-cli/package.nix b/pkgs/by-name/ke/keycloak-config-cli/package.nix
new file mode 100644
index 000000000000..04099c983f83
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak-config-cli/package.nix
@@ -0,0 +1,47 @@
+{
+  maven,
+  lib,
+  fetchFromGitHub,
+  jre_headless,
+  makeWrapper,
+  nix-update-script,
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
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 target/keycloak-config-cli.jar $out/share/keycloak-config-cli/keycloak-config-cli.jar
+    makeWrapper ${jre_headless}/bin/java $out/bin/keycloak-config-cli \
+      --add-flags "-jar $out/share/keycloak-config-cli/keycloak-config-cli.jar"
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/adorsys/keycloak-config-cli";
+    description = "Import YAML/JSON-formatted configuration files into Keycloak";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      anish
+    ];
+    mainProgram = "keycloak-config-cli";
+    platforms = jre_headless.meta.platforms;
+  };
+}

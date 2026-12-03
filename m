From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloakPlugins.keycloak-events: init at 0.71
Date: Thu, 03 Dec 2026 08:08:54 +0000
Message-ID: <596960.patch.57cfeb34e4f5@nixpkgs.nixlore.dev>
In-Reply-To: <596960@nixpkgs.nixlore.dev>
References: <596960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596960/commits/57cfeb34e4f58ab86336e2eb00edda023ac991e1
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ke/keycloak/all-plugins.nix      |  1 +
 .../ke/keycloak/keycloak-events/default.nix   | 46 +++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ke/keycloak/keycloak-events/default.nix

diff --git a/pkgs/by-name/ke/keycloak/all-plugins.nix b/pkgs/by-name/ke/keycloak/all-plugins.nix
index 7c3d935861e9..62d7b90ddd5c 100644
--- a/pkgs/by-name/ke/keycloak/all-plugins.nix
+++ b/pkgs/by-name/ke/keycloak/all-plugins.nix
@@ -30,6 +30,7 @@
     module = "enforce-mfa";
     description = "Keycloak authenticator that enforces MFA";
   };
+  keycloak-events = callPackage ./keycloak-events { };
   keycloak-home-idp-discovery = callPackage ./keycloak-home-idp-discovery { };
   keycloak-magic-link = callPackage ./keycloak-magic-link { };
   keycloak-orgs = callPackage ./keycloak-orgs { };
diff --git a/pkgs/by-name/ke/keycloak/keycloak-events/default.nix b/pkgs/by-name/ke/keycloak/keycloak-events/default.nix
new file mode 100644
index 000000000000..04512f524f06
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak/keycloak-events/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  maven,
+  nix-update-script,
+}:
+maven.buildMavenPackage (finalAttrs: {
+  pname = "keycloak-events";
+  version = "0.71";
+
+  src = fetchFromGitHub {
+    owner = "p2-inc";
+    repo = "keycloak-events";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Z0h+DN/v0PPYzGghge03UWuyfaoIbNVsmcKLHkQQPXw=";
+  };
+
+  mvnHash = "sha256-4ONO8TfCwvrV+44Op8rXhnXqQFJoioVJlK/06D3ry8U=";
+
+  mvnParameters = toString [
+    # no .git in src
+    "-Dmaven.buildNumber.revisionOnScmFailure=v${finalAttrs.version}"
+    "-Dspotless.check.skip=true"
+    # these start a Keycloak testcontainer
+    "-Dtest='!io/phasetwo/keycloak/resources/**,!MdcLoggerEventStoreProviderTest,!WebhookSenderEventListenerProviderTest'"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 -t "$out" target/keycloak-events-${finalAttrs.version}.jar
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/p2-inc/keycloak-events";
+    changelog = "https://github.com/p2-inc/keycloak-events/releases/tag/${finalAttrs.src.tag}";
+    description = "Keycloak event listener implementations and utilities";
+    license = lib.licenses.elastic20;
+    maintainers = with lib.maintainers; [ anish ];
+  };
+})

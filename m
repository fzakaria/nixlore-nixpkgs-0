From: "Vitor Pavan" <vipavani@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloak-config-cli: 6.4.0 -> 6.5.0
Date: Tue, 31 Mar 2026 09:25:45 +0000
Message-ID: <505242.patch.8d8b04c25633@nixpkgs.nixlore.dev>
In-Reply-To: <505242@nixpkgs.nixlore.dev>
References: <505242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505242/commits/8d8b04c25633eedca481fd220e06365b07f06465
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.5.0 adds JavaScript variable substitution support using GraalVM Polyglot/Truffle
(JavaScriptEvaluatorTest) and integration tests requiring a live Keycloak instance
via Docker/Testcontainers. Neither is available in the Nix build sandbox, so
doCheck = false is added (with mvnHash updated accordingly).

Fixes build failure in nixpkgs#505158.
---
 .../ke/keycloak/keycloak-config-cli/default.nix       | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-config-cli/default.nix b/pkgs/by-name/ke/keycloak/keycloak-config-cli/default.nix
index 2f9d8e722cba..12f852a45e7c 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-config-cli/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-config-cli/default.nix
@@ -5,16 +5,21 @@
 }:
 maven.buildMavenPackage rec {
   pname = "keycloak-config-cli";
-  version = "6.4.0";
+  version = "6.5.0";
 
   src = fetchFromGitHub {
     owner = "adorsys";
     repo = "keycloak-config-cli";
     tag = "v${version}";
-    hash = "sha256-Vg56Dz9U0eAJw+7u90MSZWmMIZttWYGXAwsXZsEfTj8=";
+    hash = "sha256-ZE5GYgh9iWheBt3VJEsNr7A6IzXKdmgdCyWnqqjBKrA=";
   };
 
-  mvnHash = "sha256-tdh8hRqGXI3zuwy55dC3La9dm2naqeCEZT4qcw37iDI=";
+  mvnHash = "sha256-MsrQHa6IksKZJjmNqS6vAsO3yZqCSoVr39rekjlESaM=";
+
+  # Tests require either a running Keycloak instance (via Docker/Testcontainers) or the
+  # GraalVM Truffle native runtime (for JavaScriptEvaluatorTest added in 6.5.0) — neither
+  # is available in the Nix build sandbox.
+  doCheck = false;
 
   # Tests use MockServer which needs to bind to a local port
   __darwinAllowLocalNetworking = true;

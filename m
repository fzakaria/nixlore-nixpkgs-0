From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb-connector-java: 3.5.10 -> 3.5.11
Date: Fri, 30 Oct 2026 09:58:55 +0000
Message-ID: <580902.patch.fe8889c08e12@nixpkgs.nixlore.dev>
In-Reply-To: <580902@nixpkgs.nixlore.dev>
References: <580902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580902/commits/fe8889c08e1256a38488ea815e8e4a8b61798409
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://mariadb.com/docs/release-notes/connectors/java/3.5/3.5.11

Fixes #580831
---
 .../by-name/ma/mariadb-connector-java/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mariadb-connector-java/package.nix b/pkgs/by-name/ma/mariadb-connector-java/package.nix
index a31363454326..52f24263985b 100644
--- a/pkgs/by-name/ma/mariadb-connector-java/package.nix
+++ b/pkgs/by-name/ma/mariadb-connector-java/package.nix
@@ -7,16 +7,25 @@
 
 maven.buildMavenPackage rec {
   pname = "mariadb-connector-java";
-  version = "3.5.10";
+  version = "3.5.11";
 
   src = fetchFromGitHub {
     owner = "mariadb-corporation";
     repo = "mariadb-connector-j";
     tag = version;
-    hash = "sha256-6xdqlk+B7h19M2BxtH00u+No/znlN4qNAP0ozxy8+W8=";
+    hash = "sha256-ov/v/0MX+5Pvh8PbPNhDATksULCjgnvw867HXs1X+8U=";
   };
 
-  mvnHash = "sha256-Y5Vm2zLS0e3UurgzZuZYAhh2GMznepXfo9evnOXSV9E=";
+  mvnHash = "sha256-tcUNqPNJQ61ZCesC6R3lEN4vnw4eqqHl17l1Nbw90uI=";
+
+  mvnParameters = lib.escapeShellArgs [
+    # Skip enrich-sbom: it needs the SBOM from makeBom, which Maven skips when offline
+    "-DskipScriptExecution=true"
+  ];
+
+  preBuild = ''
+    export MAVEN_OPTS="-Djava.io.tmpdir=$TMPDIR"
+  '';
 
   doCheck = false; # Requires networking
 

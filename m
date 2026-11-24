From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freshrss: 1.30.2 -> 1.31.0
Date: Tue, 24 Nov 2026 22:52:54 +0000
Message-ID: <592723.patch.a4286080cbd2@nixpkgs.nixlore.dev>
In-Reply-To: <592723@nixpkgs.nixlore.dev>
References: <592723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592723/commits/a4286080cbd2ff1c7ef3722a403ecd380a3f07b8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f461b3878b046dd6bc2d76a907f72c8f04ce62cb)
---
 nixos/tests/freshrss/caddy-sqlite.nix      |  2 +-
 nixos/tests/freshrss/nginx-sqlite.nix      |  2 +-
 nixos/tests/freshrss/pgsql.nix             |  2 +-
 nixos/tests/freshrss/updater.nix           |  3 ++-
 pkgs/servers/web-apps/freshrss/default.nix | 13 +++++++++----
 5 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/freshrss/caddy-sqlite.nix b/nixos/tests/freshrss/caddy-sqlite.nix
index be56795152a5..70d4d38d843d 100644
--- a/nixos/tests/freshrss/caddy-sqlite.nix
+++ b/nixos/tests/freshrss/caddy-sqlite.nix
@@ -11,7 +11,7 @@
       services.freshrss = {
         enable = true;
         baseUrl = "http://localhost";
-        passwordFile = pkgs.writeText "password" "secret";
+        passwordFile = pkgs.writeText "password" "secret123";
         dataDir = "/srv/freshrss";
         webserver = "caddy";
         virtualHost = "freshrss:80";
diff --git a/nixos/tests/freshrss/nginx-sqlite.nix b/nixos/tests/freshrss/nginx-sqlite.nix
index ab9a4dc704d3..7f9da74a37e0 100644
--- a/nixos/tests/freshrss/nginx-sqlite.nix
+++ b/nixos/tests/freshrss/nginx-sqlite.nix
@@ -11,7 +11,7 @@
       services.freshrss = {
         enable = true;
         baseUrl = "http://localhost";
-        passwordFile = pkgs.writeText "password" "secret";
+        passwordFile = pkgs.writeText "password" "secret123";
         dataDir = "/srv/freshrss";
       };
     };
diff --git a/nixos/tests/freshrss/pgsql.nix b/nixos/tests/freshrss/pgsql.nix
index 35046463bcd2..c79b0c76129b 100644
--- a/nixos/tests/freshrss/pgsql.nix
+++ b/nixos/tests/freshrss/pgsql.nix
@@ -11,7 +11,7 @@
       services.freshrss = {
         enable = true;
         baseUrl = "http://localhost";
-        passwordFile = pkgs.writeText "password" "secret";
+        passwordFile = pkgs.writeText "password" "secret123";
         dataDir = "/srv/freshrss";
         database = {
           type = "pgsql";
diff --git a/nixos/tests/freshrss/updater.nix b/nixos/tests/freshrss/updater.nix
index e13c3c12b2c1..66d9f9749471 100644
--- a/nixos/tests/freshrss/updater.nix
+++ b/nixos/tests/freshrss/updater.nix
@@ -14,7 +14,7 @@ in
       services.freshrss = {
         enable = true;
         baseUrl = "http://localhost";
-        passwordFile = pkgs.writeText "password" "secret";
+        passwordFile = pkgs.writeText "password" "secret123";
         internalHostAllowlist = [ "127.0.0.1:${toString feedPort}" ];
       };
 
@@ -66,6 +66,7 @@ in
     ''
       machine.wait_for_unit("multi-user.target")
       machine.wait_for_unit("freshrss-config.service")
+      machine.succeed("systemctl restart freshrss-config.service")
       machine.wait_for_open_port(${toString feedPort})
 
       machine.succeed(
diff --git a/pkgs/servers/web-apps/freshrss/default.nix b/pkgs/servers/web-apps/freshrss/default.nix
index 786030aa340b..8540976bc42b 100644
--- a/pkgs/servers/web-apps/freshrss/default.nix
+++ b/pkgs/servers/web-apps/freshrss/default.nix
@@ -3,19 +3,20 @@
   lib,
   fetchFromGitHub,
   nixosTests,
+  nix-update-script,
   php,
   writeText,
 }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "FreshRSS";
-  version = "1.30.2";
+  version = "1.31.0";
 
   src = fetchFromGitHub {
     owner = "FreshRSS";
     repo = "FreshRSS";
     rev = version;
-    hash = "sha256-kaRRLiV5QJ7LeC/LVfrVbgqPpuzj5MeHo0GChVIqE20=";
+    hash = "sha256-JBiARQlPQ3m1mHELQGMCcJCurDFehEfk9qPf91dYfpo=";
   };
 
   postPatch = ''
@@ -44,13 +45,17 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.tests = {
-    inherit (nixosTests) freshrss;
+  passthru = {
+    tests = {
+      inherit (nixosTests) freshrss;
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
     description = "FreshRSS is a free, self-hostable RSS aggregator";
     homepage = "https://www.freshrss.org/";
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "freshrss" version;
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
       stunkymonkey

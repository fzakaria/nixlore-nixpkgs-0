From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/hostname: handle explicitly defined FQDN and FQDN hostName
Date: Wed, 26 Nov 2025 05:20:10 +0000
Message-ID: <465155.patch.a8870bd6adb2@nixpkgs.nixlore.dev>
In-Reply-To: <465155@nixpkgs.nixlore.dev>
References: <465155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465155/commits/a8870bd6adb25e1c1fbcbba00431bdb68cc3da2f
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hostname.nix | 41 ++++++++++++++++++++++++++++------------
 1 file changed, 29 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index 9c5917a58692..62d5d5847845 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -9,9 +9,16 @@ with pkgs.lib;
 
 let
   makeHostNameTest =
-    hostName: domain: fqdnOrNull:
+    hostName: domain: explicitFqdn: expectedFqdn:
     let
-      fqdn = hostName + (optionalString (domain != null) ".${domain}");
+      fqdn =
+        if expectedFqdn != null then
+          expectedFqdn
+        else
+          hostName + (optionalString (domain != null) ".${domain}");
+      expectedDomain =
+        if hasInfix "." fqdn then concatStringsSep "." (drop 1 (splitString "." fqdn)) else null;
+
       getStr =
         str: # maybeString2String
         let
@@ -30,8 +37,13 @@ let
       nodes.machine =
         { lib, ... }:
         {
-          networking.hostName = hostName;
-          networking.domain = domain;
+          networking = {
+            hostName = hostName;
+            domain = domain;
+          }
+          // lib.optionalAttrs (explicitFqdn != null) {
+            fqdn = explicitFqdn;
+          };
 
           environment.systemPackages = with pkgs; [
             inetutils
@@ -43,17 +55,16 @@ let
         ''
           start_all()
 
-          machine = ${hostName}
-
           machine.systemctl("start network-online.target")
           machine.wait_for_unit("network-online.target")
 
-          # Test if NixOS computes the correct FQDN (either a FQDN or an error/null):
-          assert "${getStr nodes.machine.networking.fqdn}" == "${getStr fqdnOrNull}"
+          # Test if NixOS computes the correct FQDN (either an FQDN or an error/null):
+          assert "${getStr nodes.machine.networking.fqdn}" == "${getStr expectedFqdn}"
 
           # The FQDN, domain name, and hostname detection should work as expected:
           assert "${fqdn}" == machine.succeed("hostname --fqdn").strip()
-          assert "${optionalString (domain != null) domain}" == machine.succeed("dnsdomainname").strip()
+          domain = "${optionalString (expectedDomain != null) expectedDomain}"
+          assert domain == machine.succeed("dnsdomainname").strip()
           assert (
               "${hostName}"
               == machine.succeed(
@@ -68,7 +79,7 @@ let
           assert "localhost" == machine.succeed("getent hosts ::1 | awk '{print $2}'").strip()
 
           # 127.0.0.2 should resolve back to the FQDN and hostname:
-          fqdn_and_host_name = "${optionalString (domain != null) "${hostName}.${domain} "}${hostName}"
+          fqdn_and_host_name = "${optionalString (fqdn != hostName) "${fqdn} "}${hostName}"
           assert (
               fqdn_and_host_name
               == machine.succeed("getent hosts 127.0.0.2 | awk '{print $2,$3}'").strip()
@@ -80,7 +91,13 @@ let
 
 in
 {
-  noExplicitDomain = makeHostNameTest "ahost" null null;
+  hostNameOnly = makeHostNameTest "ahost" null null null;
+
+  explicitDomain = makeHostNameTest "ahost" "adomain" null "ahost.adomain";
+
+  explicitFqdn = makeHostNameTest "ahost" "domain1" "ahost.domain2" "ahost.domain2";
+
+  fqdnHostName = makeHostNameTest "ahost.adomain" null null "ahost.adomain";
 
-  explicitDomain = makeHostNameTest "ahost" "adomain" "ahost.adomain";
+  fqdnHostNameExplicitFqdn = makeHostNameTest "ahost.domain1" null "ahost.domain2" "ahost.domain2";
 }

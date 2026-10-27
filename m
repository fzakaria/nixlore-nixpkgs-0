From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postfix-tlspol: bind service unit to socket unit
Date: Tue, 27 Oct 2026 20:48:55 +0000
Message-ID: <579786.patch.91b26a01442d@nixpkgs.nixlore.dev>
In-Reply-To: <579786@nixpkgs.nixlore.dev>
References: <579786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579786/commits/91b26a01442d7cc8befe83a6063ddffb6f306e4e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reliably fixes restarting the service.
---
 nixos/modules/services/mail/postfix-tlspol.nix | 5 +++++
 nixos/tests/postfix-tlspol.nix                 | 1 -
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/postfix-tlspol.nix b/nixos/modules/services/mail/postfix-tlspol.nix
index 8d267d04d52e..af8d56e4415b 100644
--- a/nixos/modules/services/mail/postfix-tlspol.nix
+++ b/nixos/modules/services/mail/postfix-tlspol.nix
@@ -182,11 +182,15 @@ in
         after = [
           "nss-lookup.target"
           "network-online.target"
+          "postfix-tlspol.socket"
         ];
         wants = [
           "nss-lookup.target"
           "network-online.target"
         ];
+        bindsTo = [
+          "postfix-tlspol.socket"
+        ];
 
         description = "Postfix DANE/MTA-STS TLS policy socketmap service";
         documentation = [ "https://github.com/Zuplu/postfix-tlspol" ];
@@ -228,6 +232,7 @@ in
           ReadOnlyPaths = [ "/etc/postfix-tlspol/config.yaml" ];
           RemoveIPC = true;
           RestrictAddressFamilies = [
+            # For outbound sockets and telemetry only
             "AF_INET"
             "AF_INET6"
           ];
diff --git a/nixos/tests/postfix-tlspol.nix b/nixos/tests/postfix-tlspol.nix
index 76a99b920c75..df75c2f37efc 100644
--- a/nixos/tests/postfix-tlspol.nix
+++ b/nixos/tests/postfix-tlspol.nix
@@ -39,7 +39,6 @@
     with subtest("Metrics listener"):
       machine.log(machine.succeed("curl --silent --fail http://localhost:8642/metrics | grep --quiet postfix_tlspol_queries_total"))
 
-
     with subtest("Hardening"):
       machine.log(machine.execute("systemd-analyze security postfix-tlspol.service | grep -v ✓")[1])
   '';

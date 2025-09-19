From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] audit: don't install broken audit-rules.service
Date: Fri, 19 Sep 2025 09:04:06 +0000
Message-ID: <444275.patch.8dd99d547d84@nixpkgs.nixlore.dev>
In-Reply-To: <444275@nixpkgs.nixlore.dev>
References: <444275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444275/commits/8dd99d547d845d3aa5209cec157fb07733b06953
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/auditd.nix | 3 ---
 pkgs/by-name/au/audit/package.nix | 5 +++++
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
index 49a99ea30354..3c3c20280746 100644
--- a/nixos/modules/security/auditd.nix
+++ b/nixos/modules/security/auditd.nix
@@ -259,9 +259,6 @@ in
     systemd.tmpfiles.packages = [ pkgs.audit.out ];
     systemd.packages = [ pkgs.audit.out ];
 
-    # will try to look in /etc for rules to load, which we don't set up
-    systemd.services.audit-rules.enable = lib.mkDefault false;
-
     systemd.services.auditd = {
       wantedBy = [ "multi-user.target" ];
 
diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
index 704b5bbffdb1..59e46a287b6b 100644
--- a/pkgs/by-name/au/audit/package.nix
+++ b/pkgs/by-name/au/audit/package.nix
@@ -114,6 +114,9 @@ stdenv.mkDerivation (finalAttrs: {
     installShellCompletion --bash init.d/audit.bash_completion
   '';
 
+  # audit-rules.service relies on augenrules, and is not useful on a nixos system.
+  # It is intended to collect rule files from /etc/audit/rules.d, which we don't set up.
+  # Instead, we load audit rules in a dedicated module.
   postFixup = ''
     substituteInPlace $bin/bin/augenrules \
       --replace-fail "/sbin/auditctl -R" "$bin/bin/auditctl -R" \
@@ -127,6 +130,8 @@ stdenv.mkDerivation (finalAttrs: {
           coreutils
         ]
       }
+
+      rm $out/lib/systemd/system/audit-rules.service
   '';
 
   enableParallelBuilding = true;

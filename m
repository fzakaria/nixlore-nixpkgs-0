From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/security/pki: distrust various roots with compromised intermediates
Date: Tue, 20 Oct 2026 12:55:43 +0000
Message-ID: <576390.patch.16ac0cd8f4eb@nixpkgs.nixlore.dev>
In-Reply-To: <576390@nixpkgs.nixlore.dev>
References: <576390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576390/commits/16ac0cd8f4ebfa760f843348bb8c6d5037ea0333
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Private keys for the intermediate CAs have apparently leaked.
---
 nixos/modules/security/ca.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
index f634b9766961..7b527495b839 100644
--- a/nixos/modules/security/ca.nix
+++ b/nixos/modules/security/ca.nix
@@ -8,7 +8,15 @@ let
   cfg = config.security.pki;
 
   cacertPackage = pkgs.cacert.override {
-    blacklist = cfg.caCertificateBlacklist;
+    blacklist = cfg.caCertificateBlacklist ++ [
+      # CVE-2026-111943
+      "Comodo AAA Services root"
+      # https://hg-edge.mozilla.org/projects/nss/rev/26d38a0c3fb81e7fb2acedbaf4c42dd21dce0517
+      "emSign ECC Root CA - G3"
+      # https://hg-edge.mozilla.org/projects/nss/rev/8159223c48ceeb1273a1915bca95a517294ab0e0
+      "emSign Root CA - C1"
+      "emSign ECC Root CA - C3"
+    ];
     extraCertificateFiles = cfg.certificateFiles;
     extraCertificateStrings = cfg.certificates;
   };

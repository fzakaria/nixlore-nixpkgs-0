From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fail2ban: revert fix for dovecot filter's journalmatch
Date: Wed, 10 Jun 2026 00:04:01 +0000
Message-ID: <530140.patch.4804ea1ac70c@nixpkgs.nixlore.dev>
In-Reply-To: <530140@nixpkgs.nixlore.dev>
References: <530140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530140/commits/4804ea1ac70ccc7580a12b28f9a52621adc06ce9
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the dovecot systemd service has been renamed to `dovecot.service`
the fix causes fail2ban to ignore any log entries produced by dovecot.
Since it was originally added as a workaround for the service being
named `dovecot2.service` it can just be removed, see NixOS/nixpkgs#63600.
---
 pkgs/by-name/fa/fail2ban/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/fa/fail2ban/package.nix b/pkgs/by-name/fa/fail2ban/package.nix
index e851036fbafa..989edc8c7a3b 100644
--- a/pkgs/by-name/fa/fail2ban/package.nix
+++ b/pkgs/by-name/fa/fail2ban/package.nix
@@ -52,9 +52,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       substituteInPlace $i \
         --replace /usr/sbin/sendmail sendmail
     done
-
-    substituteInPlace config/filter.d/dovecot.conf \
-      --replace dovecot.service dovecot2.service
   '';
 
   doCheck = false;

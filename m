From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python314Packages.oslo-i18n: clean up failing tests
Date: Wed, 05 Aug 2026 14:08:18 +0000
Message-ID: <549548.patch.5b69ff950eff@nixpkgs.nixlore.dev>
In-Reply-To: <549548@nixpkgs.nixlore.dev>
References: <549548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549548/commits/5b69ff950efff0c48e50196beac9ff4821551ce2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oslo-i18n/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-i18n/default.nix b/pkgs/development/python-modules/oslo-i18n/default.nix
index c93201cd9e3a..4f65f6174cdc 100644
--- a/pkgs/development/python-modules/oslo-i18n/default.nix
+++ b/pkgs/development/python-modules/oslo-i18n/default.nix
@@ -40,10 +40,7 @@ buildPythonPackage rec {
   checkPhase = ''
     runHook preCheck
 
-    stestr run -e <(echo "
-    # list is not deduped
-    oslo_i18n.tests.test_gettextutils.GettextTest.test_get_available_languages
-    ")
+    stestr run
 
     runHook postCheck
   '';

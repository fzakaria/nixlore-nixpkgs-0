From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.python-ldap: adopt package
Date: Fri, 23 Oct 2026 04:36:08 +0000
Message-ID: <577659.patch.cd236a6eb517@nixpkgs.nixlore.dev>
In-Reply-To: <577659@nixpkgs.nixlore.dev>
References: <577659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577659/commits/cd236a6eb51767d080748dcbd0af14fcdaa3f672
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add self as maintainer
* update `meta.license` attribute to reflect some code is MIT licenses
---
 pkgs/development/python-modules/python-ldap/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
index b005fdaa8edb..cc2b35348c8b 100644
--- a/pkgs/development/python-modules/python-ldap/default.nix
+++ b/pkgs/development/python-modules/python-ldap/default.nix
@@ -73,7 +73,12 @@ buildPythonPackage (finalAttrs: {
     downloadPage = "https://github.com/python-ldap/python-ldap";
     homepage = "https://www.python-ldap.org/";
     changelog = "https://github.com/python-ldap/python-ldap/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.psfl;
-    maintainers = [ ];
+    license = lib.licenses.AND [
+      lib.licenses.psfl
+      lib.licenses.mit # for contributions after 2021-07-01 and specific contributors
+    ];
+    maintainers = with lib.maintainers; [
+      debtquity
+    ];
   };
 })

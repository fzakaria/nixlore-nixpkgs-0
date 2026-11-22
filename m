From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-filer: mark insecure
Date: Sun, 22 Nov 2026 04:44:25 +0000
Message-ID: <591589.patch.6da8bdd68b13@nixpkgs.nixlore.dev>
In-Reply-To: <591589@nixpkgs.nixlore.dev>
References: <591589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591589/commits/6da8bdd68b13c1cb00c05e0fefda1590614b386b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-filer/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/django-filer/default.nix b/pkgs/development/python-modules/django-filer/default.nix
index 9c0ae46f9ccc..2e7314057fb9 100644
--- a/pkgs/development/python-modules/django-filer/default.nix
+++ b/pkgs/development/python-modules/django-filer/default.nix
@@ -55,6 +55,9 @@ buildPythonPackage rec {
     changelog = "https://github.com/django-cms/django-filer/blob/${src.tag}/CHANGELOG.rst";
     description = "File management application for Django";
     homepage = "https://github.com/django-cms/django-filer";
+    knownVulnerabilities = [
+      "CVE-2026-69131"
+    ];
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.onny ];
   };

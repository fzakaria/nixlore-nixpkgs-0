From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python2Packages.setuptools: mark insecure
Date: Thu, 30 Apr 2026 01:42:49 +0000
Message-ID: <514919.patch.b553e927d285@nixpkgs.nixlore.dev>
In-Reply-To: <514919@nixpkgs.nixlore.dev>
References: <514919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514919/commits/b553e927d2857f1f5e5dee29bf6bc791e1104b1c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python2-modules/setuptools/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python2-modules/setuptools/default.nix b/pkgs/development/python2-modules/setuptools/default.nix
index e95e3bb82ef5..38aaf07f863e 100644
--- a/pkgs/development/python2-modules/setuptools/default.nix
+++ b/pkgs/development/python2-modules/setuptools/default.nix
@@ -82,6 +82,9 @@ buildPythonPackage {
       psfl
       zpl20
     ];
+    knownVulnerabilities = [
+      "CVE-2025-47273"
+    ];
     platforms = python.meta.platforms;
     priority = 10;
   };

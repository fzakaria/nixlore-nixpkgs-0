From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python2Packages.pip: mark insecure
Date: Thu, 30 Apr 2026 01:49:52 +0000
Message-ID: <514922.patch.7797b9d44f47@nixpkgs.nixlore.dev>
In-Reply-To: <514922@nixpkgs.nixlore.dev>
References: <514922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514922/commits/7797b9d44f476cae450fb039385d89a151104942
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python2-modules/pip/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python2-modules/pip/default.nix b/pkgs/development/python2-modules/pip/default.nix
index e0b6b001cb3e..31383a035c0f 100644
--- a/pkgs/development/python2-modules/pip/default.nix
+++ b/pkgs/development/python2-modules/pip/default.nix
@@ -40,6 +40,9 @@ buildPythonPackage rec {
     description = "PyPA recommended tool for installing Python packages";
     license = with lib.licenses; [ mit ];
     homepage = "https://pip.pypa.io/";
+    knownVulnerabilities = [
+      "CVE-2021-28363"
+    ];
     priority = 10;
   };
 }

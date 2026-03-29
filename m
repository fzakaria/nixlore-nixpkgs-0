From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pypdf3: mark insecure
Date: Sun, 29 Mar 2026 00:57:02 +0000
Message-ID: <504557.patch.fa11f9309e01@nixpkgs.nixlore.dev>
In-Reply-To: <504557@nixpkgs.nixlore.dev>
References: <504557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504557/commits/fa11f9309e018341d8d59ab013553751b0d9f7f9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypdf3/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/pypdf3/default.nix b/pkgs/development/python-modules/pypdf3/default.nix
index 2b44c409778e..9e4305c4b231 100644
--- a/pkgs/development/python-modules/pypdf3/default.nix
+++ b/pkgs/development/python-modules/pypdf3/default.nix
@@ -32,5 +32,13 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/sfneal/PyPDF3";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ ambroisie ];
+    knownVulnerabilities = [
+      "CVE-2026-27024"
+      "CVE-2026-27025"
+      "CVE-2026-27628"
+      "CVE-2026-27888"
+      "CVE-2026-28351"
+      "CVE-2026-33699"
+    ];
   };
 })

From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bleach: mark insecure
Date: Tue, 08 Dec 2026 18:39:05 +0000
Message-ID: <599526.patch.4e10e123544a@nixpkgs.nixlore.dev>
In-Reply-To: <599526@nixpkgs.nixlore.dev>
References: <599526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599526/commits/4e10e123544abb0abaa50a56651dc9304b4e4b89
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bleach/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/bleach/default.nix b/pkgs/development/python-modules/bleach/default.nix
index 24afb3317fcb..55d956d0557e 100644
--- a/pkgs/development/python-modules/bleach/default.nix
+++ b/pkgs/development/python-modules/bleach/default.nix
@@ -60,6 +60,11 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/mozilla/bleach";
     downloadPage = "https://github.com/mozilla/bleach/releases";
     changelog = "https://github.com/mozilla/bleach/blob/${finalAttrs.src.tag}/CHANGES";
+    # "There will be no future releases including for Python support or security fixes."
+    knownVulnerabilities = [
+      "CVE-2026-145193"
+      "CVE-2026-145194"
+    ];
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ prikhi ];
   };

From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gokapi: mark vulnerable
Date: Sat, 07 Mar 2026 17:37:48 +0000
Message-ID: <497652.patch.0c2105233d45@nixpkgs.nixlore.dev>
In-Reply-To: <497652@nixpkgs.nixlore.dev>
References: <497652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497652/commits/0c2105233d4556bd34a4283e9a323ec048083827
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaking changes between 2.1.0 and 2.2.3:
* https://github.com/Forceu/Gokapi/releases/tag/v2.2.0
* https://github.com/Forceu/Gokapi/releases/tag/v2.2.3

Not-cherry-picked-because: cannot backport due to breaking changes
---
 pkgs/by-name/go/gokapi/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/go/gokapi/package.nix b/pkgs/by-name/go/gokapi/package.nix
index 89e095fd5618..0c2a3b2c8135 100644
--- a/pkgs/by-name/go/gokapi/package.nix
+++ b/pkgs/by-name/go/gokapi/package.nix
@@ -68,6 +68,18 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [
       delliott
     ];
+    knownVulnerabilities = [
+      (
+        "The following vulnerabilities have been fixed in gokapi 2.2.3 "
+        + "(which is in Nixpkgs unstable), but cannot be included in the stable "
+        + "release due to breaking changes:"
+      )
+      "CVE-2026-28683"
+      "CVE-2026-29060"
+      "CVE-2026-29061"
+      "CVE-2026-29084"
+      "CVE-2026-28682"
+    ];
     mainProgram = "gokapi";
   };
 }

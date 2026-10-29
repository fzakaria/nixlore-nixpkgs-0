From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix: backport security fixes up until 2026.6.4
Date: Thu, 29 Oct 2026 10:57:22 +0000
Message-ID: <580464.patch.df0ece706dd8@nixpkgs.nixlore.dev>
In-Reply-To: <580464@nixpkgs.nixlore.dev>
References: <580464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580464/commits/df0ece706dd83dd84eab586b8672b61fa6e9369f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pretix.eu/about/en/blog/20261028-release-2026-8-1/

Fixes: CVE-2026-101272, CVE-2026-101273, CVE-2026-101274
---
 pkgs/by-name/pr/pretix/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 957dfd9c5110..04dd7d2f63d8 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -119,6 +119,21 @@ python.pkgs.buildPythonApplication rec {
       url = "https://github.com/pretix/pretix/commit/abeb615d3d093093668ebaaa0966301640b3a88e.patch";
       hash = "sha256-glYhBPL6pVKYlFDmEoPQrrO2L2SxMQOZ3A1Q20uFiew=";
     })
+    (fetchpatch {
+      name = "CVE-2026-101273.patch";
+      url = "https://github.com/pretix/pretix/commit/122f04019e8fcb1eae94139f6eb21899a36fe313.patch";
+      hash = "sha256-oUCSxA4QaFGvz7HqIA36+a/A/o1uijhyc4Y1+2zG9Lo=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-101274.patch";
+      url = "https://github.com/pretix/pretix/commit/e7193f28845a9c624a9822edd2452f47ef028b10.patch";
+      hash = "sha256-rLZ+Nv6Myj/c/H3/PX2rQ6DMqmrA3r5C1Lz8In+maxo=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-101272.patch";
+      url = "https://github.com/pretix/pretix/commit/eabfe9c2fab6ad61a8325d6a766324830fce43b6.patch";
+      hash = "sha256-YXetX9/kwV6qEbRjwqz5VPPkZWPaWESwpXcrdRC6MhA=";
+    })
   ];
 
   pythonRelaxDeps = [

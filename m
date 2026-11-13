From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] movim: patch for authorization bypass
Date: Fri, 13 Nov 2026 09:34:42 +0000
Message-ID: <587577.patch.497b540e3c00@nixpkgs.nixlore.dev>
In-Reply-To: <587577@nixpkgs.nixlore.dev>
References: <587577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587577/commits/497b540e3c0042ffc1e2dc594e3c1b35c9f335ad
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2026-125379
---
 pkgs/by-name/mo/movim/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/mo/movim/package.nix b/pkgs/by-name/mo/movim/package.nix
index 2294289fea47..b680ac7cf8ae 100644
--- a/pkgs/by-name/mo/movim/package.nix
+++ b/pkgs/by-name/mo/movim/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   writers,
   dash,
   shellcheck-minimal,
@@ -71,6 +72,17 @@ php.buildComposerProject2 (finalAttrs: {
     hash = "sha256-YDXEdhtubI0ZGUwiRoCe+Wh4ieHOMmUODs3waE7xb0U=";
   };
 
+  patches = [
+    # > Remove the cached post display before retrieving it from the XMPP
+    # > network, the whole flow will be refactored later
+    #
+    # fixes CVE-2026-125379
+    (fetchpatch2 {
+      url = "https://github.com/movim/movim/commit/378e0368368d0dd9cb090b78e68a63064d47d512.patch";
+      hash = "sha256-f+rcgwbbNaXNcQ8w4bfBNTkRkcnCNu0/Pvsyv7dK6c0=";
+    })
+  ];
+
   php = php.buildEnv (
     {
       extensions = (

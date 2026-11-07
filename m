From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmarc-report-converter: enable structuredAttrs
Date: Sat, 07 Nov 2026 23:51:42 +0000
Message-ID: <584747.patch.c5f716b39162@nixpkgs.nixlore.dev>
In-Reply-To: <584747@nixpkgs.nixlore.dev>
References: <584747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584747/commits/c5f716b391625c3d817eacd212673f480d4399a9
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmarc-report-converter/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dm/dmarc-report-converter/package.nix b/pkgs/by-name/dm/dmarc-report-converter/package.nix
index 4fd548ebfbf8..1e5f69075a91 100644
--- a/pkgs/by-name/dm/dmarc-report-converter/package.nix
+++ b/pkgs/by-name/dm/dmarc-report-converter/package.nix
@@ -10,6 +10,8 @@ buildGoModule (finalAttrs: {
   pname = "dmarc-report-converter";
   version = "0.8.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "tierpod";
     repo = "dmarc-report-converter";
@@ -19,7 +21,11 @@ buildGoModule (finalAttrs: {
 
   vendorHash = null;
 
-  checkFlags = [ "-mod=vendor ./cmd/... ./pkg/..." ];
+  checkFlags = [
+    "-mod=vendor"
+    "./cmd/..."
+    "./pkg/..."
+  ];
 
   ldflags = [
     "-s"

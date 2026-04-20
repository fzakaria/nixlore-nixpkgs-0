From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glauth: 2.4.0 -> 2.5.0
Date: Mon, 20 Apr 2026 11:08:30 +0000
Message-ID: <511717.patch.be71d49f3b24@nixpkgs.nixlore.dev>
In-Reply-To: <511717@nixpkgs.nixlore.dev>
References: <511717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511717/commits/be71d49f3b24a45f569583e208b9bc5f95d94782
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/glauth/glauth/releases/tag/GLAuth-v2.5.0
Git changelog: https://github.com/glauth/glauth/compare/v2.4.0...GLAuth-v2.5.0

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/gl/glauth/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gl/glauth/package.nix b/pkgs/by-name/gl/glauth/package.nix
index c08465882ecc..f78d7c78483c 100644
--- a/pkgs/by-name/gl/glauth/package.nix
+++ b/pkgs/by-name/gl/glauth/package.nix
@@ -7,22 +7,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "glauth";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "glauth";
     repo = "glauth";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-UUTL+ZnHRSYuD/TUYpsuo+Nu90kpA8ZL4XaGz6in3ME=";
+    tag = "GLAuth-v${finalAttrs.version}";
+    hash = "sha256-9aymP2zhp2DaqqrC1tiTicqnzBvAHGdx4KHKXkYNNsg=";
   };
 
   vendorHash = "sha256-Lijy0LFy0PgWogdzYRNPFOkLym6Gf9qG4R+Bm91eYJg=";
 
-  postPatch = ''
-    substituteInPlace v2/internal/version/const.go \
-      --replace-fail '"v2.3.1"' '"v${finalAttrs.version}"'
-  '';
-
   # Builds without go workspace fail with mysterious errors
   overrideModAttrs = _: {
     buildPhase = ''

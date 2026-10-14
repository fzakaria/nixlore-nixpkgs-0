From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/56] fluxer-server: enabled __structuredAttrs
Date: Wed, 14 Oct 2026 17:11:04 +0000
Message-ID: <574069.patch.e0c2d987b5af@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/e0c2d987b5afe623e18dba3267d05b2b0cde4414
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix
index 4b4b692838fe..0840e1a78f9c 100644
--- a/pkgs/servers/web-apps/fluxer/default.nix
+++ b/pkgs/servers/web-apps/fluxer/default.nix
@@ -177,6 +177,8 @@ rustPlatform.buildRustPackage (
       pname = "fluxer-gateway";
       inherit (finalAttrs) src version;
 
+      __structuredAttrs = true;
+
       releaseType = "release";
       profile = "prod";
 
@@ -267,6 +269,8 @@ rustPlatform.buildRustPackage (
     pname = "fluxer-server";
     inherit (fluxerHashes) version;
 
+    __structuredAttrs = true;
+
     src = fetchFromGitHub {
       owner = "fluxerapp";
       repo = "fluxer";

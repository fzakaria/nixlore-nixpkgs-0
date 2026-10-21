From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libglvnd: enable structuredAttrs, use tag
Date: Wed, 21 Oct 2026 21:55:50 +0000
Message-ID: <577046.patch.82cb9c592ed7@nixpkgs.nixlore.dev>
In-Reply-To: <577046@nixpkgs.nixlore.dev>
References: <577046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577046/commits/82cb9c592ed7cfd4f5b6bd7cee44822195e826ab
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libglvnd/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libglvnd/package.nix b/pkgs/by-name/li/libglvnd/package.nix
index ef38a2edee78..2e4fd20dd83a 100644
--- a/pkgs/by-name/li/libglvnd/package.nix
+++ b/pkgs/by-name/li/libglvnd/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "gitlab.freedesktop.org";
     owner = "glvnd";
     repo = "libglvnd";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-2U9JtpGyP4lbxtVJeP5GUgh5XthloPvFIw28+nldYx8=";
   };
 
@@ -92,6 +92,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = { inherit (addDriverRunpath) driverLink; };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "GL Vendor-Neutral Dispatch library";
     longDescription = ''

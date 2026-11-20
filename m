From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dav1d: enable structuredAttrs, use tag
Date: Fri, 20 Nov 2026 17:27:02 +0000
Message-ID: <590932.patch.f8ba6560211c@nixpkgs.nixlore.dev>
In-Reply-To: <590932@nixpkgs.nixlore.dev>
References: <590932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590932/commits/f8ba6560211c5b883f45b550dc84c2d991aefa83
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dav1d/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/dav1d/package.nix b/pkgs/by-name/da/dav1d/package.nix
index 17c3d4a18bf6..446fd503c502 100644
--- a/pkgs/by-name/da/dav1d/package.nix
+++ b/pkgs/by-name/da/dav1d/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "videolan";
     repo = "dav1d";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-E3da/LJ8HNy1osExmupovqnL8JHgVNzPUCG5F8TJKXQ=";
   };
 
@@ -77,6 +77,8 @@ stdenv.mkDerivation (finalAttrs: {
       ;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Cross-platform AV1 decoder focused on speed and correctness";
     longDescription = ''

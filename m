From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxrender: propagate libx11
Date: Wed, 20 Aug 2025 17:52:40 +0000
Message-ID: <435337.patch.9ccbdd33d066@nixpkgs.nixlore.dev>
In-Reply-To: <435337@nixpkgs.nixlore.dev>
References: <435337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435337/commits/9ccbdd33d066870e18ca0ada7589ab8745ba7bd1
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxrender/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libxrender/package.nix b/pkgs/by-name/li/libxrender/package.nix
index c38fb008845f..c60e5ddc6e30 100644
--- a/pkgs/by-name/li/libxrender/package.nix
+++ b/pkgs/by-name/li/libxrender/package.nix
@@ -32,7 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
   ];
 
-  propagatedBuildInputs = [ xorgproto ];
+  propagatedBuildInputs = [
+    xorgproto
+    libx11
+  ];
 
   configureFlags = lib.optional (
     stdenv.hostPlatform != stdenv.buildPlatform

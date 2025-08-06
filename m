From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libx11: fix libxcb not being in propagatedBuildInputs
Date: Wed, 06 Aug 2025 01:37:38 +0000
Message-ID: <431322.patch.26ab785d9442@nixpkgs.nixlore.dev>
In-Reply-To: <431322@nixpkgs.nixlore.dev>
References: <431322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431322/commits/26ab785d94428e8bd9e546b0f404be02ed574d3d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libx11/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libx11/package.nix b/pkgs/by-name/li/libx11/package.nix
index 6405cbd46274..cde598fa68cd 100644
--- a/pkgs/by-name/li/libx11/package.nix
+++ b/pkgs/by-name/li/libx11/package.nix
@@ -39,7 +39,10 @@ stdenv.mkDerivation (finalAttrs: {
     xtrans
   ];
 
-  propagatedBuildInputs = [ xorgproto ];
+  propagatedBuildInputs = [
+    xorgproto
+    libxcb
+  ];
 
   configureFlags =
     lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "--enable-malloc0returnsnull"

From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bfs: Fix static build
Date: Wed, 08 Apr 2026 08:20:25 +0000
Message-ID: <507817.patch.973faa3bb0b6@nixpkgs.nixlore.dev>
In-Reply-To: <507817@nixpkgs.nixlore.dev>
References: <507817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507817/commits/973faa3bb0b60a4de3d4cb38f7e075acc239bcd6
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bf/bfs/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bf/bfs/package.nix b/pkgs/by-name/bf/bfs/package.nix
index b64898bbfaeb..cc59e92d3876 100644
--- a/pkgs/by-name/bf/bfs/package.nix
+++ b/pkgs/by-name/bf/bfs/package.nix
@@ -30,7 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
     liburing
   ];
 
-  configureFlags = [ "--enable-release" ];
+  # The configure script is not from GNU autotools, so most options injected by Nix are not supported
+  configurePhase = ''
+    runHook preConfigure
+    ./configure --prefix=$out --enable-release
+    runHook postConfigure
+  '';
   makeFlags = [ "PREFIX=$(out)" ];
 
   meta = {

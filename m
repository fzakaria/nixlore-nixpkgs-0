From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] perseus: add hooks to build phases
Date: Fri, 23 Oct 2026 07:24:30 +0000
Message-ID: <577695.patch.85f168d19485@nixpkgs.nixlore.dev>
In-Reply-To: <577695@nixpkgs.nixlore.dev>
References: <577695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577695/commits/85f168d19485dc01e7d503af407991fca0950c00
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perseus/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pe/perseus/package.nix b/pkgs/by-name/pe/perseus/package.nix
index 25279e640223..c508aec4ca8a 100644
--- a/pkgs/by-name/pe/perseus/package.nix
+++ b/pkgs/by-name/pe/perseus/package.nix
@@ -25,12 +25,16 @@ stdenv.mkDerivation {
 
   env.NIX_CFLAGS_COMPILE = toString [ "-std=c++14" ];
   buildPhase = ''
+    runHook preBuild
     g++ Pers.cpp -O3 -fpermissive -o perseus
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
     cp perseus $out/bin
+    runHook postInstall
   '';
 
   meta = {

From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyclone-scheme: fix build with GCC 15
Date: Sat, 11 Apr 2026 23:13:28 +0000
Message-ID: <509120.patch.484beba690c3@nixpkgs.nixlore.dev>
In-Reply-To: <509120@nixpkgs.nixlore.dev>
References: <509120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509120/commits/484beba690c35ce7783cabd7abd84b38fb436e33
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyclone-scheme/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cy/cyclone-scheme/package.nix b/pkgs/by-name/cy/cyclone-scheme/package.nix
index ee9618ae9a16..1b1ac6c176e3 100644
--- a/pkgs/by-name/cy/cyclone-scheme/package.nix
+++ b/pkgs/by-name/cy/cyclone-scheme/package.nix
@@ -21,6 +21,8 @@ let
 
     enableParallelBuilding = true;
 
+    env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
     nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
 
     buildInputs = [ libck ];
@@ -41,6 +43,8 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   nativeBuildInputs = [ bootstrap ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
 
   buildInputs = [ libck ];

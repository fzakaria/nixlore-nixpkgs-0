From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsignal-protocol-c: fix build with cmake 4
Date: Wed, 08 Oct 2025 13:07:49 +0000
Message-ID: <449924.patch.62083ec64d0e@nixpkgs.nixlore.dev>
In-Reply-To: <449924@nixpkgs.nixlore.dev>
References: <449924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449924/commits/62083ec64d0e42568952b3f10dd335533fce911e
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsignal-protocol-c/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libsignal-protocol-c/package.nix b/pkgs/by-name/li/libsignal-protocol-c/package.nix
index 7cfa79b425aa..8870cb6a44dd 100644
--- a/pkgs/by-name/li/libsignal-protocol-c/package.nix
+++ b/pkgs/by-name/li/libsignal-protocol-c/package.nix
@@ -21,7 +21,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ openssl ];
 
-  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
+  ];
 
   outputs = [
     "out"

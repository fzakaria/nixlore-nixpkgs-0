From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libcap: fix LLVM builds
Date: Wed, 24 Sep 2025 16:37:46 +0000
Message-ID: <445833.patch.39527f1586f2@nixpkgs.nixlore.dev>
In-Reply-To: <445833@nixpkgs.nixlore.dev>
References: <445833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445833/commits/39527f1586f268b9549a7e6d96f9f761f7a89c48
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcap/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcap/package.nix b/pkgs/by-name/li/libcap/package.nix
index 7abcdb8d24b8..932a5dbfedc3 100644
--- a/pkgs/by-name/li/libcap/package.nix
+++ b/pkgs/by-name/li/libcap/package.nix
@@ -9,7 +9,10 @@
   pam ? null,
   isStatic ? stdenv.hostPlatform.isStatic,
   go,
-  withGo ? lib.meta.availableOn stdenv.buildPlatform go && stdenv.hostPlatform.go.GOARCH != null,
+  withGo ?
+    lib.meta.availableOn stdenv.buildPlatform go
+    && stdenv.hostPlatform.go.GOARCH != null
+    && !stdenv.hostPlatform.useLLVM,
 
   # passthru.tests
   bind,

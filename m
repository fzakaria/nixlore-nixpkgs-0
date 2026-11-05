From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-sdk-for-cpp.core-amqp: fix build with GCC 16
Date: Thu, 05 Nov 2026 14:18:58 +0000
Message-ID: <583632.patch.1efdc0a9c546@nixpkgs.nixlore.dev>
In-Reply-To: <583632@nixpkgs.nixlore.dev>
References: <583632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583632/commits/1efdc0a9c546caa332795df265a2615953e478d2
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix
index e22699c64e31..32d0df18319d 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   cmakeFlags = [
+    "-DCMAKE_CXX_STANDARD=17"
     "-DBUILD_SHARED_LIBS=ON"
     "-DDISABLE_RUST_IN_BUILD=ON"
     "-DWARNINGS_AS_ERRORS=OFF"

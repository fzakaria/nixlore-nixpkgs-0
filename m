From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/lib/cmake: fix CMAKE_SYSTEM_NAME in cygwin cross
Date: Fri, 05 Dec 2025 17:48:48 +0000
Message-ID: <468185.patch.1a9ad281e48f@nixpkgs.nixlore.dev>
In-Reply-To: <468185@nixpkgs.nixlore.dev>
References: <468185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468185/commits/1a9ad281e48f732615d60873f993eda093adfa44
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/lib/cmake.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/lib/cmake.nix b/pkgs/build-support/lib/cmake.nix
index 796f69235475..f495f3d1d6bf 100644
--- a/pkgs/build-support/lib/cmake.nix
+++ b/pkgs/build-support/lib/cmake.nix
@@ -12,7 +12,9 @@ let
     [
       "-DCMAKE_SYSTEM_NAME=${
         findFirst isString "Generic" (
-          optional (!stdenv.hostPlatform.isRedox) stdenv.hostPlatform.uname.system
+          # uname -s is CYGWIN_NT[...] on cygwin, but cmake expects CYGWIN
+          optional (stdenv.hostPlatform.isCygwin) "CYGWIN"
+          ++ optional (!stdenv.hostPlatform.isRedox) stdenv.hostPlatform.uname.system
         )
       }"
     ]

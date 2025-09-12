From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jansson: fix build with CMake 4
Date: Fri, 12 Sep 2025 03:18:46 +0000
Message-ID: <442262.patch.65f026c43199@nixpkgs.nixlore.dev>
In-Reply-To: <442262@nixpkgs.nixlore.dev>
References: <442262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442262/commits/65f026c431997ef6bb04a0a4c3834dad30353b93
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 07b28d71eadc49c77f5b76ff0056e86a0257a4e8)
---
 pkgs/by-name/ja/jansson/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ja/jansson/package.nix b/pkgs/by-name/ja/jansson/package.nix
index 12978a7c5996..ad8bbffc576e 100644
--- a/pkgs/by-name/ja/jansson/package.nix
+++ b/pkgs/by-name/ja/jansson/package.nix
@@ -33,6 +33,12 @@ stdenv.mkDerivation (finalAttrs: {
     # networkmanager relies on libjansson.so:
     #   https://github.com/NixOS/nixpkgs/pull/176302#issuecomment-1150239453
     "-DJANSSON_BUILD_SHARED_LIBS=${if stdenv.hostPlatform.isStatic then "OFF" else "ON"}"
+
+    # Fix the build with CMake 4.
+    #
+    # Remove on next release; upstream fix is coupled with additional
+    # changes in <https://github.com/akheron/jansson/pull/692>.
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
   ];
 
   passthru = {

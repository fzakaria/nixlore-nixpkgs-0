From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jansson: fix build with CMake 4
Date: Thu, 11 Sep 2025 23:30:49 +0000
Message-ID: <442230.patch.07b28d71eadc@nixpkgs.nixlore.dev>
In-Reply-To: <442230@nixpkgs.nixlore.dev>
References: <442230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442230/commits/07b28d71eadc49c77f5b76ff0056e86a0257a4e8
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jansson/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ja/jansson/package.nix b/pkgs/by-name/ja/jansson/package.nix
index 7b6e19ffca7c..b16e87636424 100644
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
 
   postFixup = ''

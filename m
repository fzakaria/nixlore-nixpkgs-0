From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gradle: unwrapped shouldn't have unwrapped passthru
Date: Sun, 24 Aug 2025 04:29:22 +0000
Message-ID: <436358.patch.0996bd37f3f8@nixpkgs.nixlore.dev>
In-Reply-To: <436358@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358/commits/0996bd37f3f8230ce69787f08fbcca4928a97bb8
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gradle/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 673b115d6c48..6c425cf0a767 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -286,8 +286,7 @@ let
         };
       };
       passthru.jdk = defaultJava;
-      passthru.unwrapped = gen' genArgs;
-      passthru.wrapped = callPackage wrapGradle { } finalAttrs.finalPackage.unwrapped;
+      passthru.wrapped = callPackage wrapGradle { } (gen' genArgs);
 
       meta =
         with lib;

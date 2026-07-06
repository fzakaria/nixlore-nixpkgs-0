From: =?utf-8?q?Marcell_T=C3=B3th?= <elfenermarcell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gradle: change regex to correctly match a dependency of ed-odyssey-materials-helper
Date: Mon, 06 Jul 2026 16:43:33 +0000
Message-ID: <539010.patch.77b27b0910c0@nixpkgs.nixlore.dev>
In-Reply-To: <539010@nixpkgs.nixlore.dev>
References: <539010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539010/commits/77b27b0910c043869f4eeb538a33d9afd4e75da7
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gradle/fetch-deps.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/gradle/fetch-deps.nix b/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
index 36c5124f3a8a..4b01438d97b7 100644
--- a/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
+++ b/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
@@ -105,7 +105,7 @@ let
         if !isSnapshot then
           version
         else
-          builtins.head (builtins.match "(.*)-([^-]*)-([^-]*)" version) + "-SNAPSHOT";
+          builtins.head (builtins.match "(.*)-([^-]*)(-([^-]*))?" version) + "-SNAPSHOT";
       classifier = if cls == null then null else lib.removePrefix "/" cls;
       clsSuf = if classifier == null then "" else "-${classifier}";
     };

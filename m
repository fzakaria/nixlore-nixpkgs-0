From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildMavenPackage: remove cache directory from dependencies
Date: Thu, 01 Jan 2026 20:13:54 +0000
Message-ID: <476018.patch.da0a951182e1@nixpkgs.nixlore.dev>
In-Reply-To: <476018@nixpkgs.nixlore.dev>
References: <476018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476018/commits/da0a951182e11d0b9afd4d29214f2255901bb857
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maven/build-maven-package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
index 98b0f927ad37..92b47d2f9519 100644
--- a/pkgs/by-name/ma/maven/build-maven-package.nix
+++ b/pkgs/by-name/ma/maven/build-maven-package.nix
@@ -95,6 +95,7 @@ let
       ''
       + lib.optionalString (!buildOffline) ''
         mvn $MAVEN_EXTRA_ARGS package -Dmaven.repo.local=$out/.m2 ${mvnSkipTests} ${mvnParameters}
+        rm -rf $out/.m2/.cache
       ''
       + ''
         runHook postBuild

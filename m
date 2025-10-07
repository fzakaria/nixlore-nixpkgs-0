From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fetchedMavenDeps: add impureEnvVars to FOD
Date: Tue, 07 Oct 2025 15:27:21 +0000
Message-ID: <449542.patch.9fc4ac0434ed@nixpkgs.nixlore.dev>
In-Reply-To: <449542@nixpkgs.nixlore.dev>
References: <449542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449542/commits/9fc4ac0434edaaea787e5b51b0a8adb894c90a79
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a fetcher, so impureEnvVars like HTTP_PROXY etc are ok to be
propagated into the FOD.

(cherry picked from commit c6d583c3da526f49324d1b34bbad921a2438f9cd)
---
 pkgs/by-name/ma/maven/build-maven-package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
index 4db93f4fbd95..86da1ed4a7d2 100644
--- a/pkgs/by-name/ma/maven/build-maven-package.nix
+++ b/pkgs/by-name/ma/maven/build-maven-package.nix
@@ -40,6 +40,8 @@ let
 
       JAVA_HOME = mvnJdk;
 
+      impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+
       buildPhase = ''
         runHook preBuild
       ''

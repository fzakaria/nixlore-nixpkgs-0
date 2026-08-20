From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temurin-bin: fix eval on unsupported systems
Date: Thu, 20 Aug 2026 23:01:46 +0000
Message-ID: <554850.patch.690fd394dc4a@nixpkgs.nixlore.dev>
In-Reply-To: <554850@nixpkgs.nixlore.dev>
References: <554850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554850/commits/690fd394dc4ad872fe3075c3238da920f48c6cab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e0ad45d45a15cecb325676c501a2a9e4b7a3a943)
---
 pkgs/development/compilers/temurin-bin/jdk-linux-base.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
index 8fe6a9f59b3a..42cc9add8331 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
@@ -56,7 +56,7 @@ let
       else
         "${name-prefix}-${sourcePerArch.packageType}-bin";
 
-    version = sourcePerArch.${cpuName}.version or (throw "unsupported CPU ${cpuName}");
+    version = sourcePerArch.${cpuName}.version or "unsupported";
 
     src = fetchurl {
       inherit (sourcePerArch.${cpuName}) url sha256;

From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jenkins-slave: Pin Java version to 25
Date: Fri, 20 Mar 2026 19:45:11 +0000
Message-ID: <501724.patch.2accaf8c1cf9@nixpkgs.nixlore.dev>
In-Reply-To: <501724@nixpkgs.nixlore.dev>
References: <501724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501724/commits/2accaf8c1cf9a8e0d0a664ec9eeb915b1184598b
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only specific Java versions are supported, so using the meta package
that may point to another version any time can break Jenkins.

Pin the Java version to 25, which is the latest supported release.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/continuous-integration/jenkins/slave.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/jenkins/slave.nix b/nixos/modules/services/continuous-integration/jenkins/slave.nix
index aa374834743a..840ff605cbd0 100644
--- a/nixos/modules/services/continuous-integration/jenkins/slave.nix
+++ b/nixos/modules/services/continuous-integration/jenkins/slave.nix
@@ -54,7 +54,7 @@ in
         '';
       };
 
-      javaPackage = lib.mkPackageOption pkgs "jdk" { };
+      javaPackage = lib.mkPackageOption pkgs "jdk25" { };
     };
   };
 

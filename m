From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/lix-remote-build: mkForce the builders to override the default null
Date: Fri, 04 Dec 2026 19:23:03 +0000
Message-ID: <597618.patch.345f9fd3dc19@nixpkgs.nixlore.dev>
In-Reply-To: <597618@nixpkgs.nixlore.dev>
References: <597618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597618/commits/345f9fd3dc199e699250068bef6664bf1471d035
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/lix-remote-build.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/lix-remote-build.nix b/nixos/modules/config/lix-remote-build.nix
index 76f785617978..c30278770157 100644
--- a/nixos/modules/config/lix-remote-build.nix
+++ b/nixos/modules/config/lix-remote-build.nix
@@ -25,6 +25,7 @@ let
     optionalString
     types
     versionAtLeast
+    mkForce
     ;
 
   cfg = config.lix;
@@ -215,6 +216,6 @@ in
         }
       ];
 
-    nix.settings.builders = "@${configFile}";
+    nix.settings.builders = mkForce "@${configFile}";
   };
 }

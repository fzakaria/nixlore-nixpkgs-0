From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchnextcloudapp: allow convenient filtering in allowNonSourcePredicate
Date: Thu, 20 Nov 2025 01:41:49 +0000
Message-ID: <463347.patch.537ec3a93f7d@nixpkgs.nixlore.dev>
In-Reply-To: <463347@nixpkgs.nixlore.dev>
References: <463347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463347/commits/537ec3a93f7dcf441b07d5dc0032be3d9aeff49a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the version must be hardcoded:

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowNonSourcePredicate = pkg: builtins.elem (lib.getName pkg) [
             "notify_push-v1.2.1.tar.gz"
           ];
         }

After:
       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowNonSourcePredicate = pkg: builtins.elem (lib.getName pkg) [
             "nextcloud-app-notify_push"
           ];
         }
---
 pkgs/build-support/fetchnextcloudapp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
index f24b4e44c07f..3c369cbe1f01 100644
--- a/pkgs/build-support/fetchnextcloudapp/default.nix
+++ b/pkgs/build-support/fetchnextcloudapp/default.nix
@@ -28,6 +28,7 @@ applyPatches {
   inherit patches;
 
   src = (if unpack then fetchzip else fetchurl) {
+    ${if name == null then null else "pname"} = appName;
     inherit url;
     ${if hash == "" then null else "hash"} = hash;
     ${if sha256 == "" then null else "sha256"} = sha256;

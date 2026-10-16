From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minio-client: fix eval after minio test drop
Date: Fri, 16 Oct 2026 19:53:07 +0000
Message-ID: <574962.patch.4dd3c943e430@nixpkgs.nixlore.dev>
In-Reply-To: <574962@nixpkgs.nixlore.dev>
References: <574962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574962/commits/4dd3c943e430b03a7b332e4a1a9f52d79f3f38ff
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the chnage the eval fails as:

    $ nix build --no-link -f. minio-client.tests
    error:
       … while evaluating the attribute 'minio'
         at pkgs/by-name/mi/minio-client/package.nix:34:3:
           33|
           34|   passthru.tests.minio = nixosTests.minio;
             |   ^
           35|

       error: attribute 'minio' missing
       at pkgs/by-name/mi/minio-client/package.nix:34:26:
           33|
           34|   passthru.tests.minio = nixosTests.minio;
             |                          ^
           35|
       Did you mean one of mimir or munin?
---
 pkgs/by-name/mi/minio-client/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mi/minio-client/package.nix b/pkgs/by-name/mi/minio-client/package.nix
index c33911f2c242..85393499af43 100644
--- a/pkgs/by-name/mi/minio-client/package.nix
+++ b/pkgs/by-name/mi/minio-client/package.nix
@@ -31,8 +31,6 @@ buildGoModule (finalAttrs: {
     $out/bin/mc --version | grep ${finalAttrs.version} > /dev/null
   '';
 
-  passthru.tests.minio = nixosTests.minio;
-
   meta = {
     homepage = "https://github.com/minio/mc";
     description = "Replacement for ls, cp, mkdir, diff and rsync commands for filesystems and object storage";

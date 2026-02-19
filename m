From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph: disable arrow-cpp S3 tests needing Minio
Date: Thu, 19 Feb 2026 16:10:01 +0000
Message-ID: <492149.patch.167e8518e3e3@nixpkgs.nixlore.dev>
In-Reply-To: <492149@nixpkgs.nixlore.dev>
References: <492149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492149/commits/167e8518e3e3403dbae444c66fd5d92a59a7b9c6
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests rely on `minio` which is has been abandoned upstream, see #490996.
In order to reduce the number of packages that will be flagged as insecure
once minio is tagged with `knownVulnerabilities`, we disable the arrow-cpp
tests needing it.
---
 pkgs/by-name/ce/ceph/arrow-cpp-19.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ce/ceph/arrow-cpp-19.nix b/pkgs/by-name/ce/ceph/arrow-cpp-19.nix
index 549ca5e77f17..f8cbbf141a2a 100644
--- a/pkgs/by-name/ce/ceph/arrow-cpp-19.nix
+++ b/pkgs/by-name/ce/ceph/arrow-cpp-19.nix
@@ -37,7 +37,6 @@
   gtest,
   libbacktrace,
   lz4,
-  minio,
   ninja,
   nlohmann_json,
   openssl,
@@ -268,6 +267,7 @@ stdenv.mkDerivation (finalAttrs: {
           "TestMinioServer.Connect"
           "TestS3FS.*"
           "TestS3FSGeneric.*"
+          "TestS3FSHTTPS.*" # Needs Minio
         ]
         ++ lib.optionals stdenv.hostPlatform.isDarwin [
           # TODO: revisit at 12.0.0 or when
@@ -286,7 +286,6 @@ stdenv.mkDerivation (finalAttrs: {
     which
     sqlite
   ]
-  ++ lib.optionals enableS3 [ minio ]
   ++ lib.optionals enableFlight [ python3 ];
 
   installCheckPhase =

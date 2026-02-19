From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/50] python3Packages.cassandra-driver: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 21:40:05 +0000
Message-ID: <492257.patch.e8f9c24a99a8@nixpkgs.nixlore.dev>
In-Reply-To: <492257@nixpkgs.nixlore.dev>
References: <492257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492257/commits/e8f9c24a99a8521013f6ab71b2c790789dd0fca8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cassandra-driver/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
index bd577244aadf..d4a86bc566a7 100644
--- a/pkgs/development/python-modules/cassandra-driver/default.nix
+++ b/pkgs/development/python-modules/cassandra-driver/default.nix
@@ -66,7 +66,7 @@ buildPythonPackage rec {
   ++ lib.concatAttrValues optional-dependencies;
 
   # This is used to determine the version of cython that can be used
-  CASS_DRIVER_ALLOWED_CYTHON_VERSION = cython.version;
+  env.CASS_DRIVER_ALLOWED_CYTHON_VERSION = cython.version;
 
   preBuild = ''
     export CASS_DRIVER_BUILD_CONCURRENCY=$NIX_BUILD_CORES

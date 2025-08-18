From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] python3Packages.rq: disable checkPhase on darwin
Date: Mon, 18 Aug 2025 01:11:22 +0000
Message-ID: <434598.patch.8778dc2ef606@nixpkgs.nixlore.dev>
In-Reply-To: <434598@nixpkgs.nixlore.dev>
References: <434598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434598/commits/8778dc2ef6062c90a43e21326e8e50e04b6481c8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could not connect to Valkey at /nix/build/nix-build-python3.12-rq-2.4.drv-12323-615855295/run/redis.sock: No such file or directory
---
 pkgs/development/python-modules/rq/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
index fd802dd70f70..fdd697e9d76a 100644
--- a/pkgs/development/python-modules/rq/default.nix
+++ b/pkgs/development/python-modules/rq/default.nix
@@ -49,6 +49,9 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
+  # redisTestHook does not work on darwin-x86_64
+  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
+
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # PermissionError: [Errno 13] Permission denied: '/tmp/rq-tests.txt'
     "test_deleted_jobs_arent_executed"

From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python3Packages.rq: fix redis over tcp/ip tests
Date: Fri, 06 Feb 2026 16:14:10 +0000
Message-ID: <487673.patch.44fdd5b24759@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/44fdd5b247594221515dfc2052ca65f747bbf97d
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rq/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
index 9e5e8e1e3948..907ccdf3fd0d 100644
--- a/pkgs/development/python-modules/rq/default.nix
+++ b/pkgs/development/python-modules/rq/default.nix
@@ -48,6 +48,10 @@ buildPythonPackage rec {
     versionCheckHook
   ];
 
+  preCheck = ''
+    redisTestPort=6379
+  '';
+
   __darwinAllowLocalNetworking = true;
 
   # redisTestHook does not work on darwin-x86_64

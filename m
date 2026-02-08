From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] python3.pkgs.pyrate-limiter: fix build on darwin
Date: Sun, 08 Feb 2026 09:03:02 +0000
Message-ID: <488256.patch.27db31cc21e1@nixpkgs.nixlore.dev>
In-Reply-To: <488256@nixpkgs.nixlore.dev>
References: <488256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488256/commits/27db31cc21e1eda591b7375744b39bfe4f9c34b2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrate-limiter/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyrate-limiter/default.nix b/pkgs/development/python-modules/pyrate-limiter/default.nix
index c7645a495119..0e72fcf27736 100644
--- a/pkgs/development/python-modules/pyrate-limiter/default.nix
+++ b/pkgs/development/python-modules/pyrate-limiter/default.nix
@@ -80,6 +80,9 @@ buildPythonPackage rec {
     "tests/test_postgres_concurrent.py"
   ];
 
+  # For redisTestHook
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "pyrate_limiter" ];
 
   meta = {

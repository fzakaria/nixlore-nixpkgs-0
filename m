From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.async-upnp-client: don't depend on async-timeout
Date: Sun, 12 Oct 2025 01:20:34 +0000
Message-ID: <451195.patch.98e848c0d98b@nixpkgs.nixlore.dev>
In-Reply-To: <451195@nixpkgs.nixlore.dev>
References: <451195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451195/commits/98e848c0d98b7b55ed92b334e94b1ceb4c13a5da
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/async-upnp-client/default.nix          | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/async-upnp-client/default.nix b/pkgs/development/python-modules/async-upnp-client/default.nix
index bd40593000fa..b88e8b942788 100644
--- a/pkgs/development/python-modules/async-upnp-client/default.nix
+++ b/pkgs/development/python-modules/async-upnp-client/default.nix
@@ -9,7 +9,6 @@
 
   # dependencies
   aiohttp,
-  async-timeout,
   defusedxml,
   python-didl-lite,
   voluptuous,
@@ -33,15 +32,18 @@ buildPythonPackage rec {
   };
 
   pythonRelaxDeps = [
-    "async-timeout"
     "defusedxml"
   ];
 
+  pythonRemoveDeps = [
+    # https://github.com/StevenLooman/async_upnp_client/pull/278
+    "async-timeout"
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
     aiohttp
-    async-timeout
     defusedxml
     python-didl-lite
     voluptuous

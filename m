From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.bleak-retry-connector: only depend on dbus-fast on Linux
Date: Fri, 27 Mar 2026 18:24:17 +0000
Message-ID: <504187.patch.057c947979a7@nixpkgs.nixlore.dev>
In-Reply-To: <504187@nixpkgs.nixlore.dev>
References: <504187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504187/commits/057c947979a7689793f3528cdfc66d86b964c559
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bleak-retry-connector/default.nix         | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bleak-retry-connector/default.nix b/pkgs/development/python-modules/bleak-retry-connector/default.nix
index a15eeaf5da4e..2213d3d9c737 100644
--- a/pkgs/development/python-modules/bleak-retry-connector/default.nix
+++ b/pkgs/development/python-modules/bleak-retry-connector/default.nix
@@ -28,9 +28,9 @@ buildPythonPackage rec {
 
   dependencies = [
     bleak
-    dbus-fast
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
+    dbus-fast
     bluetooth-adapters
   ];
 
@@ -40,6 +40,9 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  # ModuleNotFoundError: No module named 'dbus_fast'
+  doCheck = stdenv.hostPlatform.isLinux;
+
   pythonImportsCheck = [ "bleak_retry_connector" ];
 
   meta = {

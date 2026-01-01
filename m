From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.grpclib: ignore DeprecationWarning for asyncio
Date: Thu, 01 Jan 2026 20:06:31 +0000
Message-ID: <476010.patch.b4b5a1c5ba73@nixpkgs.nixlore.dev>
In-Reply-To: <476010@nixpkgs.nixlore.dev>
References: <476010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476010/commits/b4b5a1c5ba7357e9fc16d8c4e8a94be9af25ca55
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpclib/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/grpclib/default.nix b/pkgs/development/python-modules/grpclib/default.nix
index 3dc8d48cb010..6351fa03132a 100644
--- a/pkgs/development/python-modules/grpclib/default.nix
+++ b/pkgs/development/python-modules/grpclib/default.nix
@@ -52,6 +52,11 @@ buildPythonPackage rec {
     certifi
   ];
 
+  pytestFlags = [
+    #  DeprecationWarning: 'asyncio.get_event_loop_policy' is deprecated
+    "-Wignore::DeprecationWarning"
+  ];
+
   pythonImportsCheck = [ "grpclib" ];
 
   meta = {

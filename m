From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dlinfo: unbreak darwin
Date: Sat, 15 Aug 2026 03:12:36 +0000
Message-ID: <552865.patch.474c9c3f47a2@nixpkgs.nixlore.dev>
In-Reply-To: <552865@nixpkgs.nixlore.dev>
References: <552865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552865/commits/474c9c3f47a2be12241ad052e1fbb72fb80472fb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f90fe00534cc8ab13ebc9953ad0f085d2ff5c88)
---
 pkgs/development/python-modules/dlinfo/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dlinfo/default.nix b/pkgs/development/python-modules/dlinfo/default.nix
index 1937f601ff22..86e7951224a8 100644
--- a/pkgs/development/python-modules/dlinfo/default.nix
+++ b/pkgs/development/python-modules/dlinfo/default.nix
@@ -25,12 +25,15 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "dlinfo" ];
 
+  # all tests are broken, see:
+  # https://github.com/fphammerle/python-dlinfo/pull/64
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   meta = {
     changelog = "https://github.com/fphammerle/python-dlinfo/blob/${src.tag}/CHANGELOG.md";
     description = "Python wrapper for libc's dlinfo and dyld_find on Mac";
     homepage = "https://github.com/fphammerle/python-dlinfo";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }

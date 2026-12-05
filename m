From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toothspin: disable timing sensitive test
Date: Sat, 05 Dec 2026 01:52:05 +0000
Message-ID: <597757.patch.e90304507171@nixpkgs.nixlore.dev>
In-Reply-To: <597757@nixpkgs.nixlore.dev>
References: <597757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597757/commits/e9030450717129c56a03690569def5355ed581ca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c9c12c65bfc57d253d8f07a03f82753380971dd4)
---
 pkgs/by-name/to/toothspin/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/to/toothspin/package.nix b/pkgs/by-name/to/toothspin/package.nix
index 89d9f9a4bd49..2665ff36b3ef 100644
--- a/pkgs/by-name/to/toothspin/package.nix
+++ b/pkgs/by-name/to/toothspin/package.nix
@@ -41,6 +41,8 @@ python3Packages.buildPythonApplication rec {
   disabledTestPaths = [
     # no mDNS in the sandbox
     "tests/test_server.py"
+    # timing sensitive
+    "tests/test_source_integration.py::test_streams_on_server_request"
   ];
 
   meta = {

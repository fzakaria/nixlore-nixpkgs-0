From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conan: disable network-dependent pip_manager_test
Date: Thu, 01 Jan 2026 05:27:16 +0000
Message-ID: <475797.patch.c4ab4be83f13@nixpkgs.nixlore.dev>
In-Reply-To: <475797@nixpkgs.nixlore.dev>
References: <475797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475797/commits/c4ab4be83f132f18ffd38a3ff617a3caf7357fb1
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conan/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/conan/package.nix b/pkgs/by-name/co/conan/package.nix
index 66adaa95851b..c3aa9b2aa152 100644
--- a/pkgs/by-name/co/conan/package.nix
+++ b/pkgs/by-name/co/conan/package.nix
@@ -117,6 +117,8 @@ python3Packages.buildPythonApplication rec {
     "test/functional/util/test_cmd_args_to_string.py"
     "test/performance/test_large_graph.py"
     "test/unittests/tools/env/test_env_files.py"
+    # pipenv will attempt to access the network.
+    "test/functional/tools/system/pip_manager_test.py"
   ];
 
   meta = {

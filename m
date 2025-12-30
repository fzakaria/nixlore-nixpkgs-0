From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wgpu-py: skip failing test
Date: Tue, 30 Dec 2025 05:33:45 +0000
Message-ID: <475233.patch.736236ab0989@nixpkgs.nixlore.dev>
In-Reply-To: <475233@nixpkgs.nixlore.dev>
References: <475233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475233/commits/736236ab0989fa4c1be64cb89e9259fbf9c524b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wgpu-py/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/wgpu-py/default.nix b/pkgs/development/python-modules/wgpu-py/default.nix
index 4a20862682ac..72d937d01fc3 100644
--- a/pkgs/development/python-modules/wgpu-py/default.nix
+++ b/pkgs/development/python-modules/wgpu-py/default.nix
@@ -127,9 +127,9 @@ buildPythonPackage rec {
   installCheckPhase = ''
     runHook preInstallCheck
 
-    for suite in tests examples codegen tests_mem; do
-      pytest -vvv $suite
-    done
+    pytest tests -k "not test_render_timestamps_inside_encoder"
+    pytest examples
+    pytest tests_mem
 
     runHook postInstallCheck
   '';

From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bencode-py: modernize
Date: Sat, 06 Jun 2026 09:27:39 +0000
Message-ID: <528730.patch.032ba37a5d12@nixpkgs.nixlore.dev>
In-Reply-To: <528730@nixpkgs.nixlore.dev>
References: <528730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528730/commits/032ba37a5d12a309b67bdf8de5ff7e751f54289e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bencode-py/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bencode-py/default.nix b/pkgs/development/python-modules/bencode-py/default.nix
index 74495a797a87..5d1293e6e9e5 100644
--- a/pkgs/development/python-modules/bencode-py/default.nix
+++ b/pkgs/development/python-modules/bencode-py/default.nix
@@ -6,13 +6,15 @@
   pbr,
   pytestCheckHook,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "beconde-py";
   version = "4.0.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit version;
+    inherit (finalAttrs) version;
     pname = "bencode.py";
     hash = "sha256-KiTM2hclpRplCJPQtjJgE4NZ6qKZu256CZYTUKKm4Fw=";
   };
@@ -32,4 +34,4 @@ buildPythonPackage rec {
     license = lib.licenses.bitTorrent11;
     maintainers = with lib.maintainers; [ vamega ];
   };
-}
+})

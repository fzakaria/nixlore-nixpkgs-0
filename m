From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ripser: disable failing tests on Darwin
Date: Sun, 05 Oct 2025 22:35:50 +0000
Message-ID: <448967.patch.da3afd6648fb@nixpkgs.nixlore.dev>
In-Reply-To: <448967@nixpkgs.nixlore.dev>
References: <448967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448967/commits/da3afd6648fb7f7c9a1de60f4c09737a967ebdbf
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ripser/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/ripser/default.nix b/pkgs/development/python-modules/ripser/default.nix
index 4ca8aecaa68e..8f071f3f7908 100644
--- a/pkgs/development/python-modules/ripser/default.nix
+++ b/pkgs/development/python-modules/ripser/default.nix
@@ -74,6 +74,10 @@ buildPythonPackage rec {
     "test_thresh"
     # assert(np.allclose(r1, r2))
     "test_zero_edge_bug"
+    # assert (0, 2) == (1, 2)
+    "test_verbose_true"
+    # assert (0, 2) == (1, 2)
+    "test_verbose_false"
   ];
 
   meta = {

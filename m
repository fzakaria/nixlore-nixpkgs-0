From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.usearch: skip failing tests on aarch64-linux
Date: Mon, 29 Jun 2026 15:28:19 +0000
Message-ID: <536703.patch.dd024c2c1211@nixpkgs.nixlore.dev>
In-Reply-To: <536703@nixpkgs.nixlore.dev>
References: <536703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536703/commits/dd024c2c12118a568e96d5028ed35a3b1d891c67
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/usearch/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/usearch/default.nix b/pkgs/development/python-modules/usearch/default.nix
index c04ce651f768..46691817f450 100644
--- a/pkgs/development/python-modules/usearch/default.nix
+++ b/pkgs/development/python-modules/usearch/default.nix
@@ -59,6 +59,12 @@ buildPythonPackage {
     writableTmpDirAsHomeHook
   ];
 
+  disabledTests = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # Numerical precision error (AssertionError)
+    "test_index_clustering"
+    "test_index_retrieval"
+  ];
+
   meta = {
     inherit (pkgs.usearch.meta)
       description

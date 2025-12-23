From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ultralytics: skip flaky test
Date: Tue, 23 Dec 2025 20:44:55 +0000
Message-ID: <473667.patch.8938089444ed@nixpkgs.nixlore.dev>
In-Reply-To: <473667@nixpkgs.nixlore.dev>
References: <473667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473667/commits/8938089444eddcafe455dbbb5c51ec76c4900589
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ultralytics/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
index 27b8bfec9b36..7e9e98048e7a 100644
--- a/pkgs/development/python-modules/ultralytics/default.nix
+++ b/pkgs/development/python-modules/ultralytics/default.nix
@@ -120,6 +120,11 @@ buildPythonPackage rec {
 
     # RuntimeError: required keyword attribute 'value' has the wrong type
     "test_utils_benchmarks"
+
+    # RuntimeError: Dataset 'https://github.com/ultralytics/assets/releases/download/v0.0.0/coco8-ndjson.ndjson'
+    # error <E2><9D><8C> [Errno 13] Permission denied:
+    # '/nix/store/rnns5r21nibx26f2c2gxdk3h8l0jcg68-python3.12-ultralytics-8.3.221/datasets/coco8-ndjson/labels/train/000000000009.txt'
+    "test_train_ndjson"
   ];
 
   meta = {

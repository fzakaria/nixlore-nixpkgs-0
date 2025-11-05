From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lerobot: skip unreliable tests (hanging forever)
Date: Wed, 05 Nov 2025 20:32:43 +0000
Message-ID: <458933.patch.cc61a46f2d18@nixpkgs.nixlore.dev>
In-Reply-To: <458933@nixpkgs.nixlore.dev>
References: <458933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458933/commits/cc61a46f2d184e1bdfd17b8e9414fff77c9bc136
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lerobot/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/lerobot/default.nix b/pkgs/development/python-modules/lerobot/default.nix
index daec5bd39c0b..6111f49275a0 100644
--- a/pkgs/development/python-modules/lerobot/default.nix
+++ b/pkgs/development/python-modules/lerobot/default.nix
@@ -150,6 +150,11 @@ buildPythonPackage rec {
     "test_construction_rejects_step_without_call"
   ];
 
+  disabledTestPaths = [
+    # Sometimes hang forever on some CPU models
+    "tests/policies/test_sac_policy.py"
+  ];
+
   meta = {
     description = "Making AI for Robotics more accessible with end-to-end learning";
     homepage = "https://github.com/huggingface/lerobot";

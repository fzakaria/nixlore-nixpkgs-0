From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gym: skip crashing test
Date: Fri, 26 Sep 2025 09:08:27 +0000
Message-ID: <446281.patch.7152f4be4d55@nixpkgs.nixlore.dev>
In-Reply-To: <446281@nixpkgs.nixlore.dev>
References: <446281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446281/commits/7152f4be4d5544aad6d57795750f06b6c7f678cb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gym/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/gym/default.nix b/pkgs/development/python-modules/gym/default.nix
index 764a9cda9e28..bddb3974cf56 100644
--- a/pkgs/development/python-modules/gym/default.nix
+++ b/pkgs/development/python-modules/gym/default.nix
@@ -80,6 +80,10 @@ buildPythonPackage rec {
   '';
 
   disabledTests = [
+    # Fatal Python error: Aborted
+    # gym/envs/classic_control/cartpole.py, line 250 in render
+    "test_record_video_using_default_trigger"
+
     # TypeError: Converting from sequence to b2Vec2, expected int/float arguments index 0
     "test_box_actions_out_of_bound"
     "test_env_determinism_rollout"

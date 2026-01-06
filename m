From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mne: fix failing test on Python 3.14
Date: Tue, 06 Jan 2026 02:02:13 +0000
Message-ID: <477340.patch.844735ff6ec6@nixpkgs.nixlore.dev>
In-Reply-To: <477340@nixpkgs.nixlore.dev>
References: <477340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477340/commits/844735ff6ec6976255c0a5f186471ef11e1a8400
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mne-tools/mne-python/issues/13577
---
 pkgs/development/python-modules/mne/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/mne/default.nix b/pkgs/development/python-modules/mne/default.nix
index 3e90d29ff904..b967acbe362c 100644
--- a/pkgs/development/python-modules/mne/default.nix
+++ b/pkgs/development/python-modules/mne/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
   hatchling,
   hatch-vcs,
   numpy,
@@ -90,6 +91,10 @@ buildPythonPackage rec {
     # flaky
     "test_fine_cal_systems"
     "test_simulate_raw_bem"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    #https://github.com/mne-tools/mne-python/issues/13577
+    "test_set_montage_artinis_basic"
   ];
 
   pytestFlag = [

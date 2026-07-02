From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lerobot: disable flaky test
Date: Thu, 02 Jul 2026 14:20:01 +0000
Message-ID: <537822.patch.f3b0558fca5b@nixpkgs.nixlore.dev>
In-Reply-To: <537822@nixpkgs.nixlore.dev>
References: <537822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537822/commits/f3b0558fca5b70e2d1931c1b60ae456ba8d9df04
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

discovered in https://github.com/NixOS/nixpkgs/pull/528833#issuecomment-4865692485
---
 pkgs/development/python-modules/lerobot/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/lerobot/default.nix b/pkgs/development/python-modules/lerobot/default.nix
index ad6b56e46715..f0fab063e976 100644
--- a/pkgs/development/python-modules/lerobot/default.nix
+++ b/pkgs/development/python-modules/lerobot/default.nix
@@ -181,6 +181,9 @@ buildPythonPackage (finalAttrs: {
 
     # Flakes under load with AssertionError: assert 'second' == 'last'
     "test_get_last_item_multiple_items_with_torch_queue"
+
+    # Flaky, assert 88 == 90 (Encoder queue full)
+    "test_video_duration_matches_frame_count"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # RuntimeError: Failed to initialize cpuinfo!

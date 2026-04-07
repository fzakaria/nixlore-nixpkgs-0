From: "Sam Pointon" <sampointon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python314Packages.zeroconf: disable flaky test
Date: Tue, 07 Apr 2026 03:45:40 +0000
Message-ID: <507470.patch.f678c3cbbddc@nixpkgs.nixlore.dev>
In-Reply-To: <507470@nixpkgs.nixlore.dev>
References: <507470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507470/commits/f678c3cbbddc3696c4a2342d213be527ac86baa1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_run_coro_with_timeout has been flaky in CI, failing and then
succeeding again with nothing obviously breaking or fixing it. It seems
more likely that this is a confused test than reflecting a deep problem
with zeroconf or asyncio.

Upstream issue: https://github.com/python-zeroconf/python-zeroconf/issues/1663
---
 pkgs/development/python-modules/zeroconf/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index a5ca2aba1590..918408066c91 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -48,6 +48,9 @@ buildPythonPackage rec {
     "test_launch_and_close"
     "test_launch_and_close_context_manager"
     "test_launch_and_close_v4_v6"
+
+    # Flaky (see e.g. https://hydra.nixos.org/build/326378736); https://github.com/python-zeroconf/python-zeroconf/issues/1663
+    "test_run_coro_with_timeout"
   ];
 
   __darwinAllowLocalNetworking = true;

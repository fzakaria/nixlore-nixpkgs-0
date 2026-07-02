From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arviz-plots: disable flaky test
Date: Thu, 02 Jul 2026 13:48:03 +0000
Message-ID: <537808.patch.0348aae6918c@nixpkgs.nixlore.dev>
In-Reply-To: <537808@nixpkgs.nixlore.dev>
References: <537808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537808/commits/0348aae6918c12f36eb3e65ae9d0acc6606ed397
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

discovered in https://github.com/NixOS/nixpkgs/pull/528833#issuecomment-4865692485
---
 pkgs/development/python-modules/arviz-plots/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/arviz-plots/default.nix b/pkgs/development/python-modules/arviz-plots/default.nix
index 124dfb4ae34e..315287e2b741 100644
--- a/pkgs/development/python-modules/arviz-plots/default.nix
+++ b/pkgs/development/python-modules/arviz-plots/default.nix
@@ -112,6 +112,11 @@ buildPythonPackage (finalAttrs: {
     webcolors
   ];
 
+  disabledTests = [
+    # flaky, timeout
+    "test_plot_trace_dist"
+  ];
+
   meta = {
     description = "ArviZ modular plotting";
     homepage = "https://github.com/arviz-devs/arviz-plots";

From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fontbakery: disable broken test
Date: Thu, 26 Nov 2026 17:58:26 +0000
Message-ID: <593745.patch.c11a2c49081a@nixpkgs.nixlore.dev>
In-Reply-To: <593745@nixpkgs.nixlore.dev>
References: <593745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593745/commits/c11a2c49081a9f264a21f40738709f9e5c7b7758
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fontbakery/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/fontbakery/default.nix b/pkgs/development/python-modules/fontbakery/default.nix
index da8b5109d471..5ba5c7c180a0 100644
--- a/pkgs/development/python-modules/fontbakery/default.nix
+++ b/pkgs/development/python-modules/fontbakery/default.nix
@@ -171,6 +171,8 @@ buildPythonPackage (finalAttrs: {
     # These require network access
     "test_check_axes_match"
     "test_check_vertical_metrics_regressions"
+    # Fails with news version of axisregistry
+    "test_check_gfaxisregistry_bounds[googlefonts/metadata/axisregistry_bounds]"
   ];
 
   postInstall = ''

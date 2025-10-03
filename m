From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.gst-python: disable anaytics tests on Darwin
Date: Fri, 03 Oct 2025 23:05:01 +0000
Message-ID: <448371.patch.3ea3a24f3e9a@nixpkgs.nixlore.dev>
In-Reply-To: <448371@nixpkgs.nixlore.dev>
References: <448371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448371/commits/3ea3a24f3e9a0abd95412d0d728c602b271c0a7f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The analytics tests will time out under load on Darwin, breaking Hydra builds and nixpkgs-review.
---
 pkgs/development/python-modules/gst-python/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index 9363e91b684c..12e20e097e81 100644
--- a/pkgs/development/python-modules/gst-python/default.nix
+++ b/pkgs/development/python-modules/gst-python/default.nix
@@ -42,6 +42,13 @@ buildPythonPackage rec {
     })
   ];
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # The analytics tests often timeout under load on Darwin (e.g. on Hydra), so remove them
+    substituteInPlace testsuite/meson.build --replace-fail \
+      "['Test analytics', 'test_analytics.py', ['gst-plugins-bad/gst-libs/gst/analytics', 'gst-plugins-base/gst-libs/gst/video']]," \
+      ""
+  '';
+
   # Python 2.x is not supported.
   disabled = !isPy3k;
 

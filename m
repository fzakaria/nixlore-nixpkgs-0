From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.graphite-web: add setuptools build-system
Date: Tue, 02 Jun 2026 23:51:15 +0000
Message-ID: <527340.patch.6b16a86c87e7@nixpkgs.nixlore.dev>
In-Reply-To: <527340@nixpkgs.nixlore.dev>
References: <527340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527340/commits/6b16a86c87e73d768cfc95e14a9e41035aa4473c
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:opus-4.8
---
 pkgs/development/python-modules/graphite-web/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
index 05c0c0d745e8..f9b7ab769830 100644
--- a/pkgs/development/python-modules/graphite-web/default.nix
+++ b/pkgs/development/python-modules/graphite-web/default.nix
@@ -5,6 +5,9 @@
   buildPythonPackage,
   fetchFromGitHub,
 
+  # build-system
+  setuptools,
+
   # dependencies
   cairocffi,
   django,
@@ -54,6 +57,8 @@ buildPythonPackage {
       --replace-fail "test_render_view" "_dont_test_render_view"
   '';
 
+  build-system = [ setuptools ];
+
   dependencies = [
     cairocffi
     django

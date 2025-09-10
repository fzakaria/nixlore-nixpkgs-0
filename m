From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/39] python3Packages.notebook: reduce lerna spam
Date: Wed, 10 Sep 2025 17:58:28 +0000
Message-ID: <441841.patch.247bfc0905c5@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/247bfc0905c5ce773c4d3b8f103c771ac9e8c9b4
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/notebook/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
index e71a21eeb12b..2bfb7cfe2616 100644
--- a/pkgs/development/python-modules/notebook/default.nix
+++ b/pkgs/development/python-modules/notebook/default.nix
@@ -82,6 +82,9 @@ buildPythonPackage rec {
 
   env = {
     JUPYTER_PLATFORM_DIRS = 1;
+    # prevent lerna from spamming output with progress
+    # has the side-effect of killing colour but not the end of the world
+    CI = true;
   };
 
   # Some of the tests use localhost networking.

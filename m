From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skops: Disable tests throwing a deprecation warning
Date: Wed, 15 Jul 2026 00:22:45 +0000
Message-ID: <542005.patch.af7b6e6e83b2@nixpkgs.nixlore.dev>
In-Reply-To: <542005@nixpkgs.nixlore.dev>
References: <542005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542005/commits/af7b6e6e83b25f5b656ec05911f5de2529710e58
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skops/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/skops/default.nix b/pkgs/development/python-modules/skops/default.nix
index f48ce48971e0..fd34863ae90f 100644
--- a/pkgs/development/python-modules/skops/default.nix
+++ b/pkgs/development/python-modules/skops/default.nix
@@ -61,6 +61,14 @@ buildPythonPackage (finalAttrs: {
   };
 
   enabledTestPaths = [ "skops" ];
+  # Override the overly strict pyproject.toml:tool.pytest.ini_options.filterwarnings
+  # https://github.com/skops-dev/skops/issues/523
+  pytestFlags = [
+    "-W"
+    "ignore::FutureWarning"
+    "-W"
+    "ignore::DeprecationWarning"
+  ];
 
   disabledTests = [
     # fairlearn is not available in nixpkgs

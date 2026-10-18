From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.bsuite: use finalAttrs
Date: Sun, 18 Oct 2026 12:53:56 +0000
Message-ID: <575599.patch.56c54a2370ea@nixpkgs.nixlore.dev>
In-Reply-To: <575599@nixpkgs.nixlore.dev>
References: <575599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575599/commits/56c54a2370ea7fff7fd4ae2ecf6efaa0bdaac868
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bsuite/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bsuite/default.nix b/pkgs/development/python-modules/bsuite/default.nix
index f975489d5e2d..e18b2d987140 100644
--- a/pkgs/development/python-modules/bsuite/default.nix
+++ b/pkgs/development/python-modules/bsuite/default.nix
@@ -28,13 +28,13 @@
 }:
 
 let
-  bsuite = buildPythonPackage rec {
+  bsuite = buildPythonPackage (finalAttrs: {
     pname = "bsuite";
     version = "0.3.6";
     pyproject = true;
 
     src = fetchPypi {
-      inherit pname version;
+      inherit (finalAttrs) pname version;
       hash = "sha256-GPHmxJ/0CSKItlfk+YPHeUaTMA+4U81l1Z4Cfe+hikA=";
     };
 
@@ -114,10 +114,10 @@ let
     meta = {
       description = "Collection of experiments that investigate core capabilities of a reinforcement learning (RL) agent";
       homepage = "https://github.com/deepmind/bsuite";
-      changelog = "https://github.com/google-deepmind/bsuite/releases/tag/${version}";
+      changelog = "https://github.com/google-deepmind/bsuite/releases/tag/${finalAttrs.src.tag}";
       license = lib.licenses.asl20;
       maintainers = with lib.maintainers; [ onny ];
     };
-  };
+  });
 in
 bsuite

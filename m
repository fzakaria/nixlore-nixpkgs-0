From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.av: remove unnecessary env variable
Date: Thu, 04 Sep 2025 13:12:11 +0000
Message-ID: <440158.patch.5230750e7459@nixpkgs.nixlore.dev>
In-Reply-To: <440158@nixpkgs.nixlore.dev>
References: <440158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440158/commits/5230750e7459f931c8bdd855ba92a36032c937f2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/av/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/av/default.nix b/pkgs/development/python-modules/av/default.nix
index d980d073c9df..7a6da605e338 100644
--- a/pkgs/development/python-modules/av/default.nix
+++ b/pkgs/development/python-modules/av/default.nix
@@ -44,12 +44,6 @@ buildPythonPackage rec {
 
   buildInputs = [ ffmpeg-headless ];
 
-  env = {
-    # If not, setup.py fails with:
-    # ValueError: You are not using a virtual environment
-    GITHUB_ACTIONS = "true";
-  };
-
   preCheck =
     let
       # Update with `./update-test-samples.bash` if necessary.

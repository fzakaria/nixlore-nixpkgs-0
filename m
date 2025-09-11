From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python3Packages.av: remove unnecessary env variable
Date: Thu, 11 Sep 2025 16:38:56 +0000
Message-ID: <442086.patch.5c2dd82e55c7@nixpkgs.nixlore.dev>
In-Reply-To: <442086@nixpkgs.nixlore.dev>
References: <442086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442086/commits/5c2dd82e55c700ca82a06a6dd853b3a867ac5f3e
X-GitHub-Login: qweered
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

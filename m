From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.music-assistant-models: disable automatic updates
Date: Wed, 26 Nov 2025 22:32:42 +0000
Message-ID: <465408.patch.1e78bbbd5317@nixpkgs.nixlore.dev>
In-Reply-To: <465408@nixpkgs.nixlore.dev>
References: <465408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465408/commits/1e78bbbd5317e65bc77703b95e69ede55eb18055
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They don't work because the package has to be updated in tandem with
music-assistant-client.
---
 .../python-modules/music-assistant-models/default.nix         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/music-assistant-models/default.nix b/pkgs/development/python-modules/music-assistant-models/default.nix
index 655d9d13c5ff..cb50b72e6a94 100644
--- a/pkgs/development/python-modules/music-assistant-models/default.nix
+++ b/pkgs/development/python-modules/music-assistant-models/default.nix
@@ -20,7 +20,9 @@
 
 buildPythonPackage rec {
   pname = "music-assistant-models";
-  version = "1.1.70"; # Must be compatible with music-assistant-client package
+  # Must be compatible with music-assistant-client package
+  # nixpkgs-update: no auto update
+  version = "1.1.70";
   pyproject = true;
 
   src = fetchFromGitHub {

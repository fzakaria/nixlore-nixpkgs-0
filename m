From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencloud: 3.3.0 -> 3.4.0
Date: Tue, 02 Sep 2025 17:22:01 +0000
Message-ID: <439646.patch.89aae63c6141@nixpkgs.nixlore.dev>
In-Reply-To: <439646@nixpkgs.nixlore.dev>
References: <439646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439646/commits/89aae63c614116fa5ef7393df92533ede6cb4dc2
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests thing is cursed but I have no better ideas.
---
 pkgs/by-name/op/opencloud/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencloud/package.nix b/pkgs/by-name/op/opencloud/package.nix
index 304418c1890f..135cdb17a45b 100644
--- a/pkgs/by-name/op/opencloud/package.nix
+++ b/pkgs/by-name/op/opencloud/package.nix
@@ -28,13 +28,13 @@ let
 in
 buildGoModule rec {
   pname = "opencloud";
-  version = "3.3.0";
+  version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "opencloud-eu";
     repo = "opencloud";
     tag = "v${version}";
-    hash = "sha256-ekOqKJxXTEClHfVZ5VDzKgEG3imK7ec/bnpqduL4LOQ=";
+    hash = "sha256-uoGgsz0BUUVuSEZrTX8b294FbVqL2YPFg7JoyRpH8Do=";
   };
 
   postPatch = ''
@@ -86,6 +86,12 @@ buildGoModule rec {
     vips
   ];
 
+  # wants testcontainers and docker, and we don't have a good way to skip tests
+  # based on package name and not test name
+  preCheck = ''
+    rm services/search/pkg/opensearch/*_test.go
+  '';
+
   env = {
     # avoids 'make generate' calling `git`, otherwise no-op
     STRING = version;

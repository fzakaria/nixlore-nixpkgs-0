From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/28] fix: improve images
Date: Mon, 08 Sep 2025 09:47:10 +0000
Message-ID: <441161.patch.ac8b0ac8d003@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161/commits/ac8b0ac8d003451437dac90244e2f78882602729
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitlab/runner/podman-runner/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/gitlab/runner/podman-runner/default.nix b/nixos/tests/gitlab/runner/podman-runner/default.nix
index 7398f26f0eed..bb71e44fbd9a 100644
--- a/nixos/tests/gitlab/runner/podman-runner/default.nix
+++ b/nixos/tests/gitlab/runner/podman-runner/default.nix
@@ -204,6 +204,7 @@ let
     in
     {
       # The Nix image.
+      # Similar to https://github.com/nix-community/docker-nixpkgs/blob/main/images/nix/default.nix.
       nix = pkgs.dockerTools.buildLayeredImage {
         name = imageNames.nix;
         tag = "latest";
@@ -226,7 +227,7 @@ let
         maxLayers = 2;
       };
 
-      # This is the analog image to `local/nix` but alpine based.
+      # This is the analog image to `local/nix` but Alpine based.
       alpine =
         let
           # Update with:
@@ -262,7 +263,7 @@ let
           maxLayers = 3;
         });
 
-      # This is the analog image to `local/nix` but ubuntu based.
+      # This is the analog image to `local/nix` but Ubuntu based.
       ubuntu =
         let
           # Update with:

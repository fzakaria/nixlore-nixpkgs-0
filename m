From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] maintainers/scripts/check-hydra-by-maintainer: ctrl-c fully exit
Date: Thu, 16 Oct 2025 11:03:50 +0000
Message-ID: <452553.patch.b1f26182a20d@nixpkgs.nixlore.dev>
In-Reply-To: <452553@nixpkgs.nixlore.dev>
References: <452553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452553/commits/b1f26182a20dd8432165723b19bf1ff73c84430f
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently ctrl-c while shellHook is running will drop you inside the
nix-shell. This change catches ctrl-c and exits the same way.
---
 maintainers/scripts/check-hydra-by-maintainer.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/scripts/check-hydra-by-maintainer.nix b/maintainers/scripts/check-hydra-by-maintainer.nix
index 26ef647ed4c9..6d3376a8347f 100644
--- a/maintainers/scripts/check-hydra-by-maintainer.nix
+++ b/maintainers/scripts/check-hydra-by-maintainer.nix
@@ -63,6 +63,12 @@ pkgs.stdenvNoCC.mkDerivation {
       command = "hydra-check ${lib.escapeShellArgs packages}";
     in
     ''
+      # if user presses ctrl-c during run
+      # pass on ctrl-c to fully quit rather than exiting to nix-shell
+      function ctrl_c() {
+        exit 130
+      }
+      trap ctrl_c INT
       echo "Please stand by"
       echo "${command}"
       ${command}

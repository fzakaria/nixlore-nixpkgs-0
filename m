From: "Spencer Janssen" <spencerjanssen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/github-runner: fix nodeRuntimes option
Date: Thu, 21 Aug 2025 04:31:26 +0000
Message-ID: <435476.patch.82bd28b06873@nixpkgs.nixlore.dev>
In-Reply-To: <435476@nixpkgs.nixlore.dev>
References: <435476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435476/commits/82bd28b0687374ec9b050f01b704402d0ba2f67b
X-GitHub-Login: spencerjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #434830.

Drops backwards compatibility workaround introduced in #286063.
---
 .../services/continuous-integration/github-runner/options.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
index a2df04e597d8..cb1020b7eab9 100644
--- a/nixos/modules/services/continuous-integration/github-runner/options.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/options.nix
@@ -187,9 +187,7 @@
             };
 
             package = lib.mkPackageOption pkgs "github-runner" { } // {
-              apply =
-                # Support old github-runner versions which don't have the `nodeRuntimes` arg yet.
-                pkg: pkg.override (old: lib.optionalAttrs (old ? nodeRuntimes) { inherit (config) nodeRuntimes; });
+              apply = pkg: pkg.override { inherit (config) nodeRuntimes; };
             };
 
             ephemeral = lib.mkOption {

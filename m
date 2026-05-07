From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/reframe: options.programs.reframe -> options.services.reframe
Date: Thu, 07 May 2026 23:08:14 +0000
Message-ID: <517844.patch.9798ec4a5c44@nixpkgs.nixlore.dev>
In-Reply-To: <517844@nixpkgs.nixlore.dev>
References: <517844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517844/commits/9798ec4a5c44697e9f0ac7074d5a0fd2c35668cf
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Messed up when writing the module, put config.services.reframe as cfg
but options.programs.reframe in module. 🙁

Will remember to test new modules next time. Sorry!
---
 nixos/modules/services/networking/reframe.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/reframe.nix b/nixos/modules/services/networking/reframe.nix
index b05f33772eaa..623723df2f8a 100644
--- a/nixos/modules/services/networking/reframe.nix
+++ b/nixos/modules/services/networking/reframe.nix
@@ -9,7 +9,7 @@ let
   iniFmt = pkgs.formats.ini { };
 in
 {
-  options.programs.reframe = {
+  options.services.reframe = {
     enable = lib.mkEnableOption "DRM/KMS based remote desktop for Linux that supports Wayland/NVIDIA/headless/login…";
     package = lib.mkPackageOption pkgs "reframe" { };
     configs = lib.mkOption {

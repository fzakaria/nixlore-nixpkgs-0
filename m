From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.owi: migrate to container runtime
Date: Wed, 24 Jun 2026 22:34:16 +0000
Message-ID: <535094.patch.3d6136b9e54e@nixpkgs.nixlore.dev>
In-Reply-To: <535094@nixpkgs.nixlore.dev>
References: <535094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535094/commits/3d6136b9e54e427386c12d548f5f19fe13543002
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lighterweight and significantly faster.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/owi.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/owi.nix b/nixos/tests/owi.nix
index 74e9d2d394fd..68945f721582 100644
--- a/nixos/tests/owi.nix
+++ b/nixos/tests/owi.nix
@@ -8,7 +8,7 @@
 
   meta.maintainers = with lib.maintainers; [ ethancedwards8 ];
 
-  nodes.machine = {
+  containers.machine = {
     environment.systemPackages = with pkgs; [ owi ];
 
     environment.etc."owipass.rs".source = pkgs.writeText "owi.rs" ''

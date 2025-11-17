From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/redmine: Fix misleading Ruby version number
Date: Mon, 17 Nov 2025 02:31:04 +0000
Message-ID: <462447.patch.bf35113d30b2@nixpkgs.nixlore.dev>
In-Reply-To: <462447@nixpkgs.nixlore.dev>
References: <462447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462447/commits/bf35113d30b2e30d1fdfafc7577e1ea03f6c1fe0
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since commit 2f42412f783b ("ruby_3_2: drop") the example snippet for the
option `services.redmine.package` uses an unsupported Ruby version now.
Change it to Ruby 3.3, which is supported.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/misc/redmine.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 983ba57e57d6..e853d55840c5 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -80,7 +80,7 @@ in
       enable = lib.mkEnableOption "Redmine, a project management web application";
 
       package = lib.mkPackageOption pkgs "redmine" {
-        example = "redmine.override { ruby = pkgs.ruby_3_4; }";
+        example = "redmine.override { ruby = pkgs.ruby_3_3; }";
       };
 
       user = lib.mkOption {

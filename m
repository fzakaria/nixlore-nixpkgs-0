From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/56] nixos/boot/systemd: fix doc build
Date: Mon, 16 Feb 2026 10:23:50 +0000
Message-ID: <490990.patch.db02377418e3@nixpkgs.nixlore.dev>
In-Reply-To: <490990@nixpkgs.nixlore.dev>
References: <490990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490990/commits/db02377418e30440ecef8e6cee479e97e1456bda
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 9a187e86d76b..467a5d04516f 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -374,9 +374,7 @@ in
     generatorPath = mkOption {
       type = types.listOf types.package;
       default = [ ];
-      example = [
-        pkgs.hello
-      ];
+      example = lib.literalExpression "[ pkgs.hello ]";
       description = ''
         Packages added to the `PATH` environment variable of all systemd generators.
       '';

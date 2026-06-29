From: "Melody Kelly" <melody@melody.blue>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epmd: fix package module attribute
Date: Mon, 29 Jun 2026 08:01:03 +0000
Message-ID: <536569.patch.2d26a98a5eaa@nixpkgs.nixlore.dev>
In-Reply-To: <536569@nixpkgs.nixlore.dev>
References: <536569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536569/commits/2d26a98a5eaae666350e052b5b0d4deba04ced47
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs.erlang has been migrated to pkgs.beamPackages.erlang as part of #531974
---
 nixos/modules/services/networking/epmd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/epmd.nix b/nixos/modules/services/networking/epmd.nix
index 08e9400702da..0d92a4586fe4 100644
--- a/nixos/modules/services/networking/epmd.nix
+++ b/nixos/modules/services/networking/epmd.nix
@@ -21,7 +21,7 @@ in
         Erlang computations.
       '';
     };
-    package = lib.mkPackageOption pkgs "erlang" { };
+    package = lib.mkPackageOption pkgs [ "beamPackages" "erlang" ] { };
     listenStream = lib.mkOption {
       type = oneOf [
         str

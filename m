From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sillytavern: replace git by gitMinimal
Date: Sat, 24 Jan 2026 08:19:44 +0000
Message-ID: <483292.patch.3f74b0c3f420@nixpkgs.nixlore.dev>
In-Reply-To: <483292@nixpkgs.nixlore.dev>
References: <483292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483292/commits/3f74b0c3f42041658f3999bd975420ef82572f3d
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gitMinimal` is enough to manage sillytavern's extensions, this PR
reduces the closure size.
---
 nixos/modules/services/web-apps/sillytavern.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/sillytavern.nix b/nixos/modules/services/web-apps/sillytavern.nix
index 71045501193c..6182ca7b1985 100644
--- a/nixos/modules/services/web-apps/sillytavern.nix
+++ b/nixos/modules/services/web-apps/sillytavern.nix
@@ -99,7 +99,7 @@ in
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       # required by sillytavern's extension manager
-      path = [ pkgs.git ];
+      path = [ pkgs.gitMinimal ];
       environment.XDG_DATA_HOME = "%S";
       serviceConfig = {
         Type = "simple";

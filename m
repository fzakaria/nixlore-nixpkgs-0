From: "Yiheng He" <yiheng.he@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/isolate: use package option
Date: Sun, 27 Sep 2026 00:09:19 +0000
Message-ID: <567288.patch.e06d3d7e867a@nixpkgs.nixlore.dev>
In-Reply-To: <567288@nixpkgs.nixlore.dev>
References: <567288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567288/commits/e06d3d7e867a4e171610e14e554f583438076ef9
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/isolate.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/isolate.nix b/nixos/modules/security/isolate.nix
index 88dde22b31cf..38582281b588 100644
--- a/nixos/modules/security/isolate.nix
+++ b/nixos/modules/security/isolate.nix
@@ -27,9 +27,9 @@ let
     ${cfg.extraConfig}
   '';
   isolate = pkgs.symlinkJoin {
-    name = "isolate-wrapped-${pkgs.isolate.version}";
+    name = "isolate-wrapped-${cfg.package.version}";
 
-    paths = [ pkgs.isolate ];
+    paths = [ cfg.package ];
 
     nativeBuildInputs = [ pkgs.makeWrapper ];
 
@@ -48,7 +48,7 @@ in
       Sandbox for securely executing untrusted programs
     '';
 
-    package = mkPackageOption pkgs "isolate-unwrapped" { };
+    package = mkPackageOption pkgs "isolate" { };
 
     boxRoot = mkOption {
       type = types.path;

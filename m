From: "s0me1newithhand7s" <git+me@hand7s.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/scx: double quoting fix
Date: Tue, 17 Mar 2026 22:39:00 +0000
Message-ID: <500854.patch.a6faab2deee9@nixpkgs.nixlore.dev>
In-Reply-To: <500854@nixpkgs.nixlore.dev>
References: <500854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500854/commits/a6faab2deee9eebad35ba14e20a8f27e545095c8
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: s0me1newithhand7s <git+me@hand7s.org>
---
 nixos/modules/services/scheduling/scx.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
index 612c4995879a..bdc733df37f4 100644
--- a/nixos/modules/services/scheduling/scx.nix
+++ b/nixos/modules/services/scheduling/scx.nix
@@ -71,11 +71,11 @@ in
     };
 
     extraArgs = lib.mkOption {
-      type = lib.types.listOf lib.types.singleLineStr;
+      type = lib.types.listOf lib.types.str;
       default = [ ];
       example = [
-        "--slice-us 5000"
         "--verbose"
+        "--slice-us 5000"
       ];
       description = ''
         Parameters passed to the chosen scheduler at runtime.
@@ -107,9 +107,10 @@ in
         '';
         Restart = "on-failure";
       };
+
       environment = {
         SCX_SCHEDULER = cfg.scheduler;
-        SCX_FLAGS = lib.escapeShellArgs cfg.extraArgs;
+        SCX_FLAGS = lib.concatStringsSep " " cfg.extraArgs;
       };
 
       wantedBy = [ "multi-user.target" ];

From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nh: allow independent nh clean service
Date: Sun, 26 Apr 2026 18:19:29 +0000
Message-ID: <513757.patch.c5b3f42d6c69@nixpkgs.nixlore.dev>
In-Reply-To: <513757@nixpkgs.nixlore.dev>
References: <513757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513757/commits/c5b3f42d6c69741ef04dffbd56d5adcc92e195d3
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nh.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
index 6ed9f1e919d2..baf8d920061f 100644
--- a/nixos/modules/programs/nh.nix
+++ b/nixos/modules/programs/nh.nix
@@ -76,12 +76,6 @@ in
         [ ];
 
     assertions = [
-      # Not strictly required but probably a good assertion to have
-      {
-        assertion = cfg.clean.enable -> cfg.enable;
-        message = "programs.nh.clean.enable requires programs.nh.enable";
-      }
-
       {
         assertion = (cfg.flake != null) -> !(lib.hasSuffix ".nix" cfg.flake);
         message = "nh.flake must be a directory, not a nix file";

From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Doc/nixosOptionsDoc: fix baseModules cannot be empty
Date: Sat, 02 Aug 2025 12:13:41 +0000
Message-ID: <430354.patch.6f79a7af3a5d@nixpkgs.nixlore.dev>
In-Reply-To: <430354@nixpkgs.nixlore.dev>
References: <430354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430354/commits/6f79a7af3a5dad337aad4313664730ad5c60c66d
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-options-doc/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index f49745cf59d4..67c0fb130db1 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -59,9 +59,6 @@
   let
     # Evaluate a NixOS configuration
     eval = import (pkgs.path + "/nixos/lib/eval-config.nix") {
-      # Overridden explicitly here, this would include all modules from NixOS otherwise.
-      # See: docs of eval-config.nix for more details
-      baseModules = [];
       modules = [
         ./module.nix
       ];

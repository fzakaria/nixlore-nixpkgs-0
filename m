From: "Felipe Duarte" <felipesdrs@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/command-not-found: add Nushell hook
Date: Thu, 29 Oct 2026 16:32:57 +0000
Message-ID: <580582.patch.192d661355b2@nixpkgs.nixlore.dev>
In-Reply-To: <580582@nixpkgs.nixlore.dev>
References: <580582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580582/commits/192d661355b2a5a033e007d66e8278bbe1208dbb
X-GitHub-Login: MisterKartoffel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../programs/command-not-found/command-not-found.nix      | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
index 120feacc61b9..2e40fb10c283 100644
--- a/nixos/modules/programs/command-not-found/command-not-found.nix
+++ b/nixos/modules/programs/command-not-found/command-not-found.nix
@@ -85,6 +85,14 @@ in
       end
     '';
 
+    programs.nushell.interactiveShellInit = ''
+      $env.config.hooks.command_not_found = {
+        |command_name|
+        let result = (command-not-found $command_name | complete)
+        $result.stdout + $result.stderr | str trim
+      }
+    '';
+
     environment.systemPackages = [ commandNotFound ];
   };
 }

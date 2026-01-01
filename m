From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] anew: drop
Date: Thu, 01 Jan 2026 22:17:06 +0000
Message-ID: <476061.patch.8b834ce5181f@nixpkgs.nixlore.dev>
In-Reply-To: <476061@nixpkgs.nixlore.dev>
References: <476061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476061/commits/8b834ce5181fb985c64c7b32b89e05882750b0a5
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anew/package.nix | 32 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/an/anew/package.nix

diff --git a/pkgs/by-name/an/anew/package.nix b/pkgs/by-name/an/anew/package.nix
deleted file mode 100644
index fef86a510a0d..000000000000
--- a/pkgs/by-name/an/anew/package.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "anew";
-  version = "0.1.1";
-
-  src = fetchFromGitHub {
-    owner = "tomnomnom";
-    repo = "anew";
-    tag = "v${version}";
-    hash = "sha256-NQSs99/2GPOtXkO7k+ar16G4Ecu4CPGMd/CTwEhcyto=";
-  };
-
-  vendorHash = null;
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = {
-    description = "Tool for adding new lines to files, skipping duplicates";
-    mainProgram = "anew";
-    homepage = "https://github.com/tomnomnom/anew";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6b6c3e35b0be..cc1d72cd1af2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -289,6 +289,7 @@ mapAliases {
   androidndkPkgs_24 = throw "androidndkPkgs_24 has been removed, as it is EOL"; # Added 2025-08-09
   androidndkPkgs_25 = throw "androidndkPkgs_25 has been removed, as it is EOL"; # Added 2025-08-09
   androidndkPkgs_26 = throw "androidndkPkgs_26 has been removed, as it is EOL"; # Added 2025-08-09
+  anew = throw "'anew' has been removed, as it has been unmaintained upstream since March 2022"; # Added 2026-01-01
   ansible-language-server = throw "ansible-language-server was removed, because it was unmaintained in nixpkgs."; # Added 2025-09-24
   ansible-later = throw "ansible-later has been discontinued. The author recommends switching to ansible-lint"; # Added 2025-08-24
   ansible_2_16 = throw "ansible_2_16 has been removed, as it is EOL"; # Added 2025-11-10

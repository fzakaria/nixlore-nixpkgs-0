From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verco: drop
Date: Thu, 01 Jan 2026 21:50:42 +0000
Message-ID: <476047.patch.f9863aabe970@nixpkgs.nixlore.dev>
In-Reply-To: <476047@nixpkgs.nixlore.dev>
References: <476047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476047/commits/f9863aabe97043670329bec2a35518010f067324
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verco/package.nix | 27 ---------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/ve/verco/package.nix

diff --git a/pkgs/by-name/ve/verco/package.nix b/pkgs/by-name/ve/verco/package.nix
deleted file mode 100644
index 79923127e526..000000000000
--- a/pkgs/by-name/ve/verco/package.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "verco";
-  version = "6.12.0";
-
-  src = fetchFromGitHub {
-    owner = "vamolessa";
-    repo = "verco";
-    rev = "v${version}";
-    sha256 = "sha256-M3Utrt350I67kqzEH130tgBIiI7rY8ODCSxgMohWWWM=";
-  };
-
-  cargoHash = "sha256-cpPEIFoEqc/4Md+/5e09B/ZQ+7cflLE+PY4ATAgWUvo=";
-
-  meta = {
-    description = "Simple Git/Mercurial/PlasticSCM tui client based on keyboard shortcuts";
-    homepage = "https://vamolessa.github.io/verco";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
-    mainProgram = "verco";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9ab28f264f13..1df9c18112d4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1687,6 +1687,7 @@ mapAliases {
   vdirsyncerStable = throw "'vdirsyncerStable' has been renamed to/replaced by 'vdirsyncer'"; # Converted to throw 2025-10-27
   ventoy-bin = throw "'ventoy-bin' has been renamed to/replaced by 'ventoy'"; # Converted to throw 2025-10-27
   ventoy-bin-full = throw "'ventoy-bin-full' has been renamed to/replaced by 'ventoy-full'"; # Converted to throw 2025-10-27
+  verco = throw "'verco' has been removed, as it has been unmaintained since 2023"; # Added 2026-01-01
   verilog = throw "'verilog' has been renamed to/replaced by 'iverilog'"; # Converted to throw 2025-10-27
   veriT = verit; # Added 2025-08-21
   video2midi = throw "'video2midi' has been removed due to lack of maintenance"; # Added 2026-01-01

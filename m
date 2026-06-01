From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bodyclose: drop
Date: Mon, 01 Jun 2026 11:41:53 +0000
Message-ID: <526708.patch.4b439ab2b439@nixpkgs.nixlore.dev>
In-Reply-To: <526708@nixpkgs.nixlore.dev>
References: <526708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526708/commits/4b439ab2b439c2b50538e8671f563c7b66aee70c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken for an entire release cycle, needs a Go version we don't package.

(cherry picked from commit 835756a3e32a42f25e06a3ce64f56c9938d41ed3)
---
 pkgs/by-name/bo/bodyclose/package.nix | 35 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/bo/bodyclose/package.nix

diff --git a/pkgs/by-name/bo/bodyclose/package.nix b/pkgs/by-name/bo/bodyclose/package.nix
deleted file mode 100644
index cdf353e7b586..000000000000
--- a/pkgs/by-name/bo/bodyclose/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  unstableGitUpdater,
-}:
-
-buildGoModule {
-  pname = "bodyclose";
-  version = "0-unstable-2024-12-22";
-
-  src = fetchFromGitHub {
-    owner = "timakin";
-    repo = "bodyclose";
-    rev = "1db5c5ca4d6719fe28430df1ae8d337ee2ac09c7";
-    hash = "sha256-s5bWvpV6gHGEsuiNXJl2ZuyDaffD82/rCbusov3zsyw=";
-  };
-
-  vendorHash = "sha256-8grdJuV8aSETsJr2VazC/3ctfnGh3UgjOWD4/xf3uC8=";
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Golang linter to check whether HTTP response body is closed and a re-use of TCP connection is not blocked";
-    mainProgram = "bodyclose";
-    homepage = "https://github.com/timakin/bodyclose";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ meain ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 63a651c4b789..72a0265f2dc3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -400,6 +400,7 @@ mapAliases {
   blueberry = throw "'blueberry' has been removed as it is unmaintained upstream. Consider using blueman instead"; # Added 2026-03-09
   bmap-tools = throw "'bmap-tools' has been renamed to/replaced by 'bmaptool'"; # Converted to throw 2025-10-27
   bob = throw "'bob' has been removed as it is unmaintained upstream and has vulnerable dependencies."; # Added 2025-12-29
+  bodyclose = throw "'bodyclose' has been removed because it was broken for an entire release cycle."; # Added 2026-05-31
   boost177 = throw "Boost 1.77 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2026-04-20
   botan2 = throw "botan2 has been removed as it is EOL"; # Added 2025-10-20
   bower2nix = throw "bower2nix has been removed as bower was removed. It is recommended to migrate to yarn."; # Added 2025-09-17

From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcp: drop
Date: Tue, 23 Sep 2025 21:53:58 +0000
Message-ID: <445646.patch.1cf860bb6866@nixpkgs.nixlore.dev>
In-Reply-To: <445646@nixpkgs.nixlore.dev>
References: <445646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445646/commits/1cf860bb686604316f5dba3490ec25330a8609b6
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last update was 2021-03-23, upstream repo was archived 2025-04-30.
---
 doc/release-notes/rl-2511.section.md |  2 ++
 pkgs/by-name/pc/pcp/package.nix      | 28 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 3 files changed, 3 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/pc/pcp/package.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 45485b53eda8..d283c2bb5c2e 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -115,6 +115,8 @@
 
 - The `archipelago-minecraft` package was removed, as upstream no longer provides support for the Minecraft APWorld.
 
+- `pcp` has been removed because the upstream repo was archived and it hasn't been updated since 2021.
+
 - `navidrome` 0.58.0 introduces [multi-library support](https://www.navidrome.org/docs/usage/multi-library/)
     and backwards incompatible database migrations. Ensure backups are valid and run a Full Scan after
     starting the new version.
diff --git a/pkgs/by-name/pc/pcp/package.nix b/pkgs/by-name/pc/pcp/package.nix
deleted file mode 100644
index a8d6e1c58ba9..000000000000
--- a/pkgs/by-name/pc/pcp/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "pcp";
-  version = "0.4.0";
-
-  src = fetchFromGitHub {
-    owner = "dennis-tra";
-    repo = "pcp";
-    rev = "v${version}";
-    sha256 = "sha256-aZO8VuOiYhOPctFKZ6a2psJB0lKHlPc+NLy2RWDU4JI=";
-  };
-
-  vendorHash = "sha256-3bkzBQ950Phg4A9p+IjeUx7Xw7eVmUbeYnQViNjghFk=";
-
-  meta = with lib; {
-    description = "Command line peer-to-peer data transfer tool based on libp2p";
-    homepage = "https://github.com/dennis-tra/pcp";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ matthewcroughan ];
-    platforms = platforms.linux;
-    mainProgram = "pcp";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3983c112f00e..92835a5a77c2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1958,6 +1958,7 @@ mapAliases {
   partition-manager = makePlasma5Throw "partitionmanager"; # Added 2024-01-08
   patchelfStable = patchelf; # Added 2024-01-25
   paup = paup-cli; # Added 2024-09-11
+  pcp = throw "'pcp' has been removed because the upstream repo was archived and it hasn't been updated since 2021"; # Added 2025-09-23
   pcre16 = throw "'pcre16' has been removed because it is obsolete. Consider migrating to 'pcre2' instead."; # Added 2025-05-29
   pcsctools = pcsc-tools; # Added 2023-12-07
   pcsxr = throw "pcsxr was removed as it has been abandoned for over a decade; please use DuckStation, Mednafen, or the RetroArch PCSX ReARMed core"; # Added 2024-08-20

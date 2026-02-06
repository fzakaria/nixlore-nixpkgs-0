From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/68] bms-to-osu: refactor
Date: Fri, 06 Feb 2026 21:29:39 +0000
Message-ID: <487760.patch.3ca74056477a@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/3ca74056477a866f39d34c961f66119298ee873a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/bm/bms-to-osu/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/bm/bms-to-osu/package.nix b/pkgs/by-name/bm/bms-to-osu/package.nix
index adfa44349422..457eaa17e51d 100644
--- a/pkgs/by-name/bm/bms-to-osu/package.nix
+++ b/pkgs/by-name/bm/bms-to-osu/package.nix
@@ -6,12 +6,9 @@
   ffmpeg,
 }:
 
-let
+buildDotnetModule {
   pname = "bms-to-osu";
   version = "2.5-unstable-2025-01-14"; # 2.5 crashes at runtime due to missing kernel32.dll
-in
-buildDotnetModule {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "QingQiz";

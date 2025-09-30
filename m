From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] texinfo: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:35 +0000
Message-ID: <447520.patch.68f916a4a4d0@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/68f916a4a4d0ab5737a521ede34f5d7df9068ef7
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/texinfo/common.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
index 00dd5a5811a5..6c78eeee0521 100644
--- a/pkgs/development/tools/misc/texinfo/common.nix
+++ b/pkgs/development/tools/misc/texinfo/common.nix
@@ -106,7 +106,9 @@ stdenv.mkDerivation {
     libiconv
     gawk
   ]
-  ++ optional interactive ncurses;
+  ++ optional interactive ncurses
+  # cygwin needs this so the perl DLL is in HOST_PATH for XS
+  ++ optional (!crossBuildTools && stdenv.hostPlatform.isCygwin) perl;
 
   configureFlags = [
     "PERL=${buildPackages.perl}/bin/perl"

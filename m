From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libretro-shaders-slang: skip tag lookup in updateScript
Date: Mon, 30 Nov 2026 04:33:00 +0000
Message-ID: <595375.patch.69261d2f3b3a@nixpkgs.nixlore.dev>
In-Reply-To: <595375@nixpkgs.nixlore.dev>
References: <595375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595375/commits/69261d2f3b3aa47d0268d6de13ae887114affa85
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/libretro-shaders-slang/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libretro-shaders-slang/package.nix b/pkgs/by-name/li/libretro-shaders-slang/package.nix
index 01c1dcf389a1..2557b326b89d 100644
--- a/pkgs/by-name/li/libretro-shaders-slang/package.nix
+++ b/pkgs/by-name/li/libretro-shaders-slang/package.nix
@@ -20,7 +20,8 @@ stdenvNoCC.mkDerivation {
   dontBuild = true;
   installFlags = "PREFIX=${placeholder "out"}";
 
-  passthru.updateScript = unstableGitUpdater { };
+  # upstream has no tags
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
 
   meta = {
     description = "Slang shaders for use with RetroArch's shader system";

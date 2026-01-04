From: "DroidCoil" <168860683+DroidCoil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] Update default.nix
Date: Sun, 04 Jan 2026 21:32:27 +0000
Message-ID: <476960.patch.800a823ba14c@nixpkgs.nixlore.dev>
In-Reply-To: <476960@nixpkgs.nixlore.dev>
References: <476960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476960/commits/800a823ba14cd9817f6abc64f2cf936bd6935b97
X-GitHub-Login: DroidCoil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/dfhack/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
index 0dc7055bb0dc..8e18d75260bd 100644
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/games/dwarf-fortress/dfhack/default.nix
@@ -157,9 +157,11 @@ stdenv.mkDerivation {
     mkdir -p .git/modules/library/xml
     touch .git/index .git/modules/library/xml/index
   '';
-postPatch = ''
+  postPatch = ''
     substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.6 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10 FATAL_ERROR)"
+      --replace-fail "cmake_minimum_required(VERSION 3.6 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
+
+    sed -i "1i #include <cstdint>" g_src/files.h
   '';
 
   cmakeFlags = [

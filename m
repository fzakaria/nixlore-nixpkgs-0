From: "DroidCoil" <168860683+DroidCoil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] Update default.nix
Date: Sun, 04 Jan 2026 21:32:34 +0000
Message-ID: <476960.patch.23c55cf70349@nixpkgs.nixlore.dev>
In-Reply-To: <476960@nixpkgs.nixlore.dev>
References: <476960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476960/commits/23c55cf7034903f06eb9d118719588f2364420e8
X-GitHub-Login: DroidCoil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/dfhack/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
index ba44954c748f..bf10ea0024b5 100644
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/games/dwarf-fortress/dfhack/default.nix
@@ -166,6 +166,8 @@ stdenv.mkDerivation {
       --replace-fail "cmake_minimum_required(VERSION 2.8.8)" "cmake_minimum_required(VERSION 3.10)"
     substituteInPlace depends/googletest/googletest/CMakeLists.txt \
       --replace-fail "cmake_minimum_required(VERSION 2.6.4)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace depends//clsocket/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10 FATAL_ERROR)"
     substituteInPlace depends/googletest/googlemock/CMakeLists.txt \
       --replace-fail "cmake_minimum_required(VERSION 2.6.4)" "cmake_minimum_required(VERSION 3.10)"
   '';

From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress-packages.dwarf-fortress_0_47_05: fix evaluation without gtk2
Date: Sun, 01 Nov 2026 13:19:36 +0000
Message-ID: <581753.patch.c642cccb606a@nixpkgs.nixlore.dev>
In-Reply-To: <581753@nixpkgs.nixlore.dev>
References: <581753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581753/commits/c642cccb606afc6807450f162ac33cd7db94caf8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfuck.nix passed the GTK2_* CMake hints for every version, so the
0.47.05 build referenced gtk2 even though it builds against gtk3. Now
that gtk2 is marked broken (#410814), this made dwarf-fortress_0_47_05
and the documented dwarf-fortress-full.override { dfVersion = "0.47.05"; }
fail to evaluate.

Only pass the hints when building against gtk2 (before 0.47.05).
0.44.12 still needs gtk2.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/dw/dwarf-fortress/unfuck.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dw/dwarf-fortress/unfuck.nix b/pkgs/by-name/dw/dwarf-fortress/unfuck.nix
index 9eceacb2e9e4..b1dd91ae9060 100644
--- a/pkgs/by-name/dw/dwarf-fortress/unfuck.nix
+++ b/pkgs/by-name/dw/dwarf-fortress/unfuck.nix
@@ -82,7 +82,8 @@ stdenv.mkDerivation {
     sed -i "1i #include <cstdint>" g_src/files.h
   '';
 
-  cmakeFlags = [
+  # Only needed to find GTK 2, see below.
+  cmakeFlags = lib.optionals (versionOlder release.unfuckRelease "0.47.05") [
     "-DGTK2_GLIBCONFIG_INCLUDE_DIR=${glib.out}/lib/glib-2.0/include"
     "-DGTK2_GDKCONFIG_INCLUDE_DIR=${gtk2.out}/lib/gtk-2.0/include"
   ];

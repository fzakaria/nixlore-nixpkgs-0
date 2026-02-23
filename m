From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quartz-wm: fix build
Date: Mon, 23 Feb 2026 05:23:58 +0000
Message-ID: <493221.patch.9d5c95e8a585@nixpkgs.nixlore.dev>
In-Reply-To: <493221@nixpkgs.nixlore.dev>
References: <493221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493221/commits/9d5c95e8a5853ca17544cb119dc0c121343bc22b
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quartz-wm/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/qu/quartz-wm/package.nix b/pkgs/by-name/qu/quartz-wm/package.nix
index ef06bf4f0af4..4907c4bf5a87 100644
--- a/pkgs/by-name/qu/quartz-wm/package.nix
+++ b/pkgs/by-name/qu/quartz-wm/package.nix
@@ -23,6 +23,12 @@ clangStdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1+KZNeR4Gq2uWBHTN53PTITHuly1Z4buR+grzdVNwhs=";
   };
 
+  postPatch = ''
+    substituteInPlace lib/dock-support.h \
+      --replace-fail '#include <ApplicationServices/ApplicationServices.h>' \
+                     '#define Picture _Picture${"\n"}#include <ApplicationServices/ApplicationServices.h>${"\n"}#undef Picture'
+  '';
+
   configureFlags = [ "--enable-xplugin-dock-support" ];
   nativeBuildInputs = [
     autoreconfHook

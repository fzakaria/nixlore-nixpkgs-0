From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] HACK: undo changes causing rebuilds
Date: Tue, 30 Sep 2025 16:25:01 +0000
Message-ID: <447520.patch.c125dfb1ffd2@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/c125dfb1ffd2e916365a62dda6bd6c5125fa5946
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/cygwin/newlib-cygwin/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
index d7234e7416cc..1ae0f9fbad01 100644
--- a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
+++ b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
@@ -139,7 +139,8 @@ in
         ];
 
         # -lintl from gettext breaks link on cygwin
-        dontAddExtraLibs = stdenv.buildPlatform.isCygwin;
+        ${if stdenv.buildPlatform.isCygwin then "dontAddExtraLibs" else null} =
+          stdenv.buildPlatform.isCygwin;
 
         buildInputs = [ w32api ];
 

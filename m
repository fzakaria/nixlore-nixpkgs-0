From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speechd: remove check for withPico in platforms
Date: Mon, 29 Jun 2026 14:42:12 +0000
Message-ID: <536688.patch.e14ce580e3c0@nixpkgs.nixlore.dev>
In-Reply-To: <536688@nixpkgs.nixlore.dev>
References: <536688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536688/commits/e14ce580e3c01d900dee2c42d17146baa2b25e70
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speechd/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index e63b5db36d92..7e1a90857a2e 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -158,8 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://devel.freebsoft.org/speechd";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ jtojnar ];
-    # TODO: remove checks for `withPico` once PR #375450 is merged
-    platforms = if withAlsa || withPico then lib.platforms.linux else lib.platforms.unix;
+    platforms = if withAlsa then lib.platforms.linux else lib.platforms.unix;
     mainProgram = "speech-dispatcher";
   };
 })

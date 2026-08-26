From: "Ross Carter" <rcarter@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avahi: Do not disable timeout cleanup on watch cleanup
Date: Wed, 26 Aug 2026 15:03:09 +0000
Message-ID: <556753.patch.cab2735a934b@nixpkgs.nixlore.dev>
In-Reply-To: <556753@nixpkgs.nixlore.dev>
References: <556753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556753/commits/cab2735a934b226f185bf1253eed35da0d5b34a1
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avahi/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/av/avahi/package.nix b/pkgs/by-name/av/avahi/package.nix
index dc9b7fee4dc6..0f15dae3aab1 100644
--- a/pkgs/by-name/av/avahi/package.nix
+++ b/pkgs/by-name/av/avahi/package.nix
@@ -178,7 +178,11 @@ stdenv.mkDerivation rec {
       url = "https://github.com/avahi/avahi/compare/0ccadca425af151ebb67f276e5cc88e50266a8e6%5E%5E...0ccadca425af151ebb67f276e5cc88e50266a8e6.patch";
       hash = "sha256-yi40iuQmTAW+nLsOIJhh7kg4vG/lqT/PCaSEBPfF2mw=";
     })
-
+    (fetchpatch {
+      name = "Do-not-disable-timeout-cleanup-on-watch-cleanup.patch";
+      url =  "https://github.com/avahi/avahi/commit/b3ad387c74f20368f6dcf60f97d20a3bf8ba9782.patch";
+      hash = "sha256-/0A0a06ajbmRGiKEbJylcZmlM+2nnZxYkb4XbaOdg8A=";
+    })
   ];
 
   postPatch = ''

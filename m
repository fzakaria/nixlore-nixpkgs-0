From: =?utf-8?q?Michal_Koutensk=C3=BD?= <michal@koutensky.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gonic: use finalAttrs
Date: Tue, 26 May 2026 08:28:16 +0000
Message-ID: <524362.patch.3c8909d356cf@nixpkgs.nixlore.dev>
In-Reply-To: <524362@nixpkgs.nixlore.dev>
References: <524362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524362/commits/3c8909d356cf2810e95c406994db7f0ba84d57c6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 738acf24b8e1f5fe3a2e4ac3ee02b3144a33fd3f)
---
 pkgs/by-name/go/gonic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gonic/package.nix b/pkgs/by-name/go/gonic/package.nix
index d25aab43dd58..228922950b82 100644
--- a/pkgs/by-name/go/gonic/package.nix
+++ b/pkgs/by-name/go/gonic/package.nix
@@ -18,13 +18,13 @@
   mpv,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "gonic";
   version = "0.21.0";
   src = fetchFromGitHub {
     owner = "sentriz";
     repo = "gonic";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-+plbpqaWWr3gA3grfl5yawEyrQyw6h6rvATqGxEO09c=";
   };
 
@@ -68,4 +68,4 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ autrimpo ];
     mainProgram = "gonic";
   };
-}
+})

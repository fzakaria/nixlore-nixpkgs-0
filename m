From: "Ming-Chuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powerline-go: 1.25 -> 1.26
Date: Thu, 15 Jan 2026 06:53:56 +0000
Message-ID: <480264.patch.939356474779@nixpkgs.nixlore.dev>
In-Reply-To: <480264@nixpkgs.nixlore.dev>
References: <480264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480264/commits/939356474779c817a61a9645aae0efea2ca240d6
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powerline-go/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/po/powerline-go/package.nix b/pkgs/by-name/po/powerline-go/package.nix
index 66c135a8689c..ed1e46aff5fa 100644
--- a/pkgs/by-name/po/powerline-go/package.nix
+++ b/pkgs/by-name/po/powerline-go/package.nix
@@ -4,25 +4,29 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "powerline-go";
-  version = "1.25";
+  version = "1.26";
 
   src = fetchFromGitHub {
     owner = "justjanne";
     repo = "powerline-go";
-    rev = "v${version}";
-    hash = "sha256-DLw/6jnJo0IAh0/Y21mfCLP4GgTFlUGvuwyWJwhzYFU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Hrg55Ot+0SpTjWM1Ulc3EZhV14EbjEF3jRSmMfC9jLw=";
   };
 
   vendorHash = "sha256-W7Lf9s689oJy4U5sQlkLt3INJwtvzU2pot3EFimp7Jw=";
 
+  ldflags = [
+    "-X github.com/justjanne/powerline-go/powerline.Version=${finalAttrs.version}"
+  ];
+
   meta = {
     description = "Powerline like prompt for Bash, ZSH and Fish";
     homepage = "https://github.com/justjanne/powerline-go";
-    changelog = "https://github.com/justjanne/powerline-go/releases/tag/v${version}";
+    changelog = "https://github.com/justjanne/powerline-go/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ sifmelcara ];
     mainProgram = "powerline-go";
   };
-}
+})

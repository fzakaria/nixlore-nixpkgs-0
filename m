From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-desktop: set meta.platforms to just linuxes
Date: Tue, 28 Apr 2026 17:58:14 +0000
Message-ID: <514490.patch.a8f7483d920f@nixpkgs.nixlore.dev>
In-Reply-To: <514490@nixpkgs.nixlore.dev>
References: <514490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514490/commits/a8f7483d920f062a76a6d8675446356230ac927a
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to get a source build going for darwin, but there's some
weird failures: https://github.com/NixOS/nixpkgs/issues/513758#issuecomment-4322896115

Fixes #513758
---
 pkgs/by-name/gi/github-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
index d63484b3d085..9d08e9e35d65 100644
--- a/pkgs/by-name/gi/github-desktop/package.nix
+++ b/pkgs/by-name/gi/github-desktop/package.nix
@@ -202,6 +202,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "github-desktop";
     maintainers = with lib.maintainers; [ dtomvan ];
-    inherit (electron.meta) platforms;
+    platforms = lib.lists.intersectLists electron.meta.platforms lib.platforms.linux;
   };
 })

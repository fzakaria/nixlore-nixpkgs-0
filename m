From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osu-lazer: add `aarch64-linux` to platforms
Date: Sun, 13 Sep 2026 16:02:06 +0000
Message-ID: <562931.patch.d112a8640993@nixpkgs.nixlore.dev>
In-Reply-To: <562931@nixpkgs.nixlore.dev>
References: <562931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562931/commits/d112a86409936e0ccb2421aca860030e029e3dd8
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

osu-lazer in contrast to osu-lazer-bin, has no score submission on
x86_64-linux either, so this won't change anything

there's no official support for it but it builds and works fine as
reported by multiple people
---
 pkgs/by-name/os/osu-lazer/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index d73706dfc66c..415c6d9c3387 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -117,7 +117,10 @@ buildDotnetModule rec {
       thiagokokada
       Guanran928
     ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
     mainProgram = "osu!";
   };
 }

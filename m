From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] writeTextFile: use printf instead of echo
Date: Wed, 11 Mar 2026 16:18:53 +0000
Message-ID: <498935.patch.a40068e04254@nixpkgs.nixlore.dev>
In-Reply-To: <498935@nixpkgs.nixlore.dev>
References: <498935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498935/commits/a40068e04254d14c5215d80e010f00d842e60b06
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is safer in the case of large strings since it doesn't trigger
"Argument list too long" errors.
---
 pkgs/build-support/trivial-builders/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 10ad4ab187e3..04e284ca9652 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -146,7 +146,7 @@ rec {
           if [ -e "$textPath" ]; then
             mv "$textPath" "$target"
           else
-            echo -n "$text" > "$target"
+            printf "%s" "$text" > "$target"
           fi
 
           if [ -n "$executable" ]; then

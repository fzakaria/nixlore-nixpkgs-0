From: "Mr. why" <silicalet@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] atomgit-cli: fix lint checks
Date: Sun, 23 Aug 2026 15:24:11 +0000
Message-ID: <555775.patch.e03abc426efe@nixpkgs.nixlore.dev>
In-Reply-To: <555775@nixpkgs.nixlore.dev>
References: <555775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555775/commits/e03abc426efe51d231228ebe851618d320271536
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
(cherry picked from commit c3783cb6c32b5a0524eb29df23a8b090eaa5b11a)
---
 pkgs/by-name/at/atomgit-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atomgit-cli/package.nix b/pkgs/by-name/at/atomgit-cli/package.nix
index c300db3104f9..39bcf62fbe39 100644
--- a/pkgs/by-name/at/atomgit-cli/package.nix
+++ b/pkgs/by-name/at/atomgit-cli/package.nix
@@ -11,6 +11,8 @@
 }:
 
 buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "atomgit-cli";
   version = "0.5.0";
 
@@ -42,9 +44,7 @@ buildGoModule (finalAttrs: {
   postFixup = ''
     wrapProgram $out/bin/ag \
       --prefix PATH : ${
-        lib.makeBinPath (
-          [ gitMinimal ] ++ lib.optionals stdenv.hostPlatform.isLinux [ xdg-utils ]
-        )
+        lib.makeBinPath ([ gitMinimal ] ++ lib.optionals stdenv.hostPlatform.isLinux [ xdg-utils ])
       }
   '';
 

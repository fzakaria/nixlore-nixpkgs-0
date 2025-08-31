From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zssh: fix build failure
Date: Sun, 31 Aug 2025 19:36:06 +0000
Message-ID: <438996.patch.a1503b80b90b@nixpkgs.nixlore.dev>
In-Reply-To: <438996@nixpkgs.nixlore.dev>
References: <438996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438996/commits/a1503b80b90ba2da1a931ed471f101ad16bb81a8
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build of zssh
The depracated type name "CPPFunction" in readline is replaced with the
replacement "rl_completion_func_t".
---
 pkgs/by-name/zs/zssh/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/zs/zssh/package.nix b/pkgs/by-name/zs/zssh/package.nix
index 8d1c933b140a..9e58e7517f0a 100644
--- a/pkgs/by-name/zs/zssh/package.nix
+++ b/pkgs/by-name/zs/zssh/package.nix
@@ -34,6 +34,9 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     sed -i 1i'#include <pty.h>' openpty.c
+    # readline has renamed the type name
+    substituteInPlace completion.c \
+      --replace-fail CPPFunction rl_completion_func_t
   '';
 
   # The makefile does not create the directories

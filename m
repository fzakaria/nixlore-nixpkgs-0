From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] ammonite: drop the disableRemoteLogging argument
Date: Fri, 14 Aug 2026 21:04:39 +0000
Message-ID: <552781.patch.f94d2111ce77@nixpkgs.nixlore.dev>
In-Reply-To: <552781@nixpkgs.nixlore.dev>
References: <552781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552781/commits/f94d2111ce7796af69e3ddac5f14048bb3dee65c
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sed behind it looks for ammonite.Main', but the 3.x launcher runs
ammonite.AmmoniteMain, so it has matched nothing for some time and the
flag was never added: the default build contains no --no-remote-logging.
Upstream removed the feature as well, and answers the flag with "Option
--no-remote-logging is deprecated (remote logging has been removed)".

So the argument only ever chose between two identical launchers, except
that passing it false also skipped the shebang.

The built output is unchanged. This does drop the argument from the
.override interface, so `ammonite.override { disableRemoteLogging = false; }`
now fails to evaluate rather than quietly doing nothing; nothing in the
tree passes it.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/development/tools/ammonite/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index 8309d84ec8f8..5fa23d5eecb8 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -11,7 +11,6 @@
   gnused,
   jq,
   nix,
-  disableRemoteLogging ? true,
 }:
 
 let
@@ -71,9 +70,6 @@ let
           echo "the amm launcher still prefers JAVA_HOME; the substitution missed" >&2
           exit 1
         fi
-      ''
-      + lib.optionalString disableRemoteLogging ''
-        sed -i "0,/ammonite.Main/{s|ammonite.Main'|ammonite.Main' --no-remote-logging|}" $out/bin/amm
       '';
 
       passthru = {

From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] ammonite: always give the launcher a shebang
Date: Fri, 14 Aug 2026 21:04:38 +0000
Message-ID: <552781.patch.9c4338865e46@nixpkgs.nixlore.dev>
In-Reply-To: <552781@nixpkgs.nixlore.dev>
References: <552781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552781/commits/9c4338865e46f8e2f1db8c560973003a7869d579
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream ships a .bat/.sh polyglot with no interpreter directive, and the
sed adding one sat inside the disableRemoteLogging block, so building with
that argument false produced a launcher execve cannot start: shells retry
it under /bin/sh, but anything calling execve directly gets ENOEXEC.

The default build is byte-identical; only the --no-remote-logging flag
stays conditional.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/development/tools/ammonite/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index 0548a017e514..8309d84ec8f8 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -51,6 +51,11 @@ let
       installPhase = ''
         install -Dm755 $src $out/bin/amm
 
+        # Upstream ships a .bat/.sh polyglot with no interpreter directive, so
+        # without this execve gives ENOEXEC to every caller that does not retry
+        # under /bin/sh the way a shell does. patchShebangs pins it afterwards.
+        sed -i '1i #!/bin/sh' $out/bin/amm
+
         # The launcher prefers $JAVA_HOME over its own default, so both branches
         # have to be pinned; patching only the default leaves `override { jre = ...; }`
         # with no effect in any shell that sets JAVA_HOME. sed rather than
@@ -69,7 +74,6 @@ let
       ''
       + lib.optionalString disableRemoteLogging ''
         sed -i "0,/ammonite.Main/{s|ammonite.Main'|ammonite.Main' --no-remote-logging|}" $out/bin/amm
-        sed -i '1i #!/bin/sh' $out/bin/amm
       '';
 
       passthru = {

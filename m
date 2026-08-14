From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] ammonite: pass the packaged jre to child processes
Date: Fri, 14 Aug 2026 21:04:40 +0000
Message-ID: <552781.patch.e55394a12b7c@nixpkgs.nixlore.dev>
In-Reply-To: <552781@nixpkgs.nixlore.dev>
References: <552781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552781/commits/e55394a12b7c26918648367d4fcf0465c83846cd
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repl pinned its own jvm but handed subprocesses whatever the shell
had. makeWrapper is not usable here because the launcher passes itself as
the classpath with -cp "$0", so the exports go ahead of the exec instead,
and the result is checked rather than assumed.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/development/tools/ammonite/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index 5fa23d5eecb8..c3168b49f41e 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -70,6 +70,16 @@ let
           echo "the amm launcher still prefers JAVA_HOME; the substitution missed" >&2
           exit 1
         fi
+
+        # Hand the same jre to whatever the repl spawns. makeWrapper is not an
+        # option here: the launcher passes itself as the classpath with -cp "$0",
+        # so a wrapper that changes $0 breaks it.
+        sed -i "/^exec /i export JAVA_HOME=\"${jre.home}\"\nexport PATH=\"${lib.makeBinPath [ jre ]}\''${PATH:+:\$PATH}\"" $out/bin/amm
+
+        if ! grep -qa "^export JAVA_HOME=" $out/bin/amm; then
+          echo "failed to insert the environment ahead of exec" >&2
+          exit 1
+        fi
       '';
 
       passthru = {

From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] fetchPypiLegacy: run python with -P
Date: Tue, 17 Nov 2026 18:55:49 +0000
Message-ID: <589612.patch.0b067d30003f@nixpkgs.nixlore.dev>
In-Reply-To: <589612@nixpkgs.nixlore.dev>
References: <589612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589612/commits/0b067d30003f709e7476b4d9b6fe621294b4490a
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python puts the directory of the script at the front of sys.path.
The script is a file at the root of the store, so sys.path[0] is /nix/store.
The first import then lists all of /nix/store.
In some sandboxes, that listing takes many minutes.
The -P flag tells Python not to add the script directory to sys.path.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/build-support/fetchpypilegacy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchpypilegacy/default.nix b/pkgs/build-support/fetchpypilegacy/default.nix
index fd73bc22dc8d..6ee5488ed16b 100644
--- a/pkgs/build-support/fetchpypilegacy/default.nix
+++ b/pkgs/build-support/fetchpypilegacy/default.nix
@@ -62,7 +62,7 @@ lib.makeOverridable (
       // optionalAttrs (!inPureEvalMode) { env.NETRC = netrc_file; }
     )
     ''
-      python ${./fetch-legacy.py} ${
+      python -P ${./fetch-legacy.py} ${
         concatStringsSep " " (map (url: "--url ${escapeShellArg url}") urls')
       } --pname ${pname} --filename ${file}
       mv ${file} $out

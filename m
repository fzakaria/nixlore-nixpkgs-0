From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] codex.tests.voice-runtime: run python with -P
Date: Tue, 17 Nov 2026 18:55:59 +0000
Message-ID: <589612.patch.81221643d933@nixpkgs.nixlore.dev>
In-Reply-To: <589612@nixpkgs.nixlore.dev>
References: <589612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589612/commits/81221643d93313940345494b8fa63c9e6c4d703b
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
 pkgs/by-name/co/codex/test-voice-runtime.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/codex/test-voice-runtime.nix b/pkgs/by-name/co/codex/test-voice-runtime.nix
index 298ba206dabf..aca6cbd0030d 100644
--- a/pkgs/by-name/co/codex/test-voice-runtime.nix
+++ b/pkgs/by-name/co/codex/test-voice-runtime.nix
@@ -8,7 +8,7 @@ runCommand "${codex.name}-voice-runtime-test"
     nativeBuildInputs = [ python3 ];
   }
   ''
-    python3 ${./test-voice-runtime.py} \
+    python3 -P ${./test-voice-runtime.py} \
       ${codex} \
       ${codex.buildCommit}
     touch $out

From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] bash: mark WASI as unsupported
Date: Mon, 26 Oct 2026 08:09:45 +0000
Message-ID: <579118.patch.195b0f862cec@nixpkgs.nixlore.dev>
In-Reply-To: <579118@nixpkgs.nixlore.dev>
References: <579118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579118/commits/195b0f862cecf52dfb45ac576209121a9862a372
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WASI has no processes, thus bash cannot work there. Now evaluation stops with an error, before the build fails.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 pkgs/shells/bash/5.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 07726320556e..5dc3ddb9f50b 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -281,7 +281,11 @@ lib.warnIf (withDocs != null)
       license = lib.licenses.gpl3Plus;
       platforms = lib.platforms.all;
       # https://github.com/NixOS/nixpkgs/issues/333338
-      badPlatforms = [ lib.systems.inspect.patterns.isMinGW ];
+      badPlatforms = [
+        lib.systems.inspect.patterns.isMinGW
+      ]
+      # WASI has no processes.
+      ++ lib.systems.inspect.patterns.isWasi;
       maintainers = with lib.maintainers; [ infinisil ];
       teams = [ lib.teams.security-review ];
       mainProgram = "bash";

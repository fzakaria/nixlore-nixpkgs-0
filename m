From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/release-notes: note shellhub-agent 0.32.0 behavior changes
Date: Tue, 01 Dec 2026 16:59:55 +0000
Message-ID: <596180.patch.eeea8d3e9cf8@nixpkgs.nixlore.dev>
In-Reply-To: <596180@nixpkgs.nixlore.dev>
References: <596180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596180/commits/eeea8d3e9cf863ce89b4792bb98d5780282f0203
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shellhub-agent 0.31.0 refuses a plain HTTP server address on a host
that is not loopback, and it needs an opt-in for SFTP on restricted
shells. Tell users which environment variables keep the old behavior.

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index b5357101c7f4..7e91cbffa5eb 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -25,6 +25,8 @@
   - Values other than booleans, ints, strings, paths or packages will be rejected.
   - `null` values now unset the value instead of producing an empty string.
 
+- `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
+
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->

From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/release-notes: note shellhub-agent 0.32.0 behavior changes
Date: Wed, 02 Dec 2026 00:35:54 +0000
Message-ID: <596356.patch.0e791c36cb87@nixpkgs.nixlore.dev>
In-Reply-To: <596356@nixpkgs.nixlore.dev>
References: <596356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596356/commits/0e791c36cb8770785f3f7ab5f8035d286a66665c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shellhub-agent 0.31.0 refuses a plain HTTP server address on a host
that is not loopback, and it needs an opt-in for SFTP on restricted
shells. Tell users which environment variables keep the old behavior.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit eeea8d3e9cf863ce89b4792bb98d5780282f0203)
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 3b7a3b31f544..16da5fa50baf 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -18,6 +18,8 @@
 
 - Create the first release note entry in this section!
 
+- `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
+
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->

From: "Lio Lunesu" <lio.lunesu@defang.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/doc: note the fetch-ec2-metadata behaviour change in 26.11
Date: Thu, 30 Jul 2026 09:37:52 +0000
Message-ID: <547362.patch.722a0c5280f4@nixpkgs.nixlore.dev>
In-Reply-To: <547362@nixpkgs.nixlore.dev>
References: <547362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547362/commits/722a0c5280f400858347337dadc852c0da9b22dd
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Machines on the amazon-image profile without a reachable metadata
service will now show a failed unit where it previously reported
success without fetching anything.

Assisted-by: Claude Code (claude-opus-5)
Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01Sxoeoon2SQcbxnaG9tExNY
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 450f2e754acd..158f0b731ca9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -139,6 +139,8 @@
 
 - `slskd` has been updated to v0.25.0, which renames the `global` option to `transfers`. Please review the [changelog](https://github.com/slskd/slskd/releases#release-0.25.0).
 
+- On the `amazon-image` profile, `fetch-ec2-metadata.service` now fails when the EC2 instance metadata service cannot be reached or rejects the IMDSv2 token, and is retried up to 5 times before it stays failed. It previously fetched nothing and reported success, so a transient IMDS failure at first boot left `/etc/ec2-metadata/user-data` missing and `amazon-init` silently skipped the instance's user data. Machines using this profile without a reachable metadata service will now show this unit as failed.
+
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->

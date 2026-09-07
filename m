From: "Byte Flavour" <synapse@byteflavour.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/doc/rl-2611: mention zitadel 4.20.3 upgrade
Date: Mon, 07 Sep 2026 21:39:49 +0000
Message-ID: <561044.patch.9081e0905d58@nixpkgs.nixlore.dev>
In-Reply-To: <561044@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044/commits/9081e0905d589a921db3c095101127cc9bf8c5cb
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 4e6cc85f96f7..a0487534b647 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -242,6 +242,11 @@
   of the [4.6 release](https://github.com/netbox-community/netbox/releases/tag/v4.6.0),
   make the required changes to your database, if needed, then upgrade by setting `services.netbox.package = pkgs.netbox_4_6;` in your configuration.
 
+- `zitadel` has been updated from 2.71.7 to 4.20.3; Nixpkgs does not package the 3.x series in between. Back up the database and read the upstream upgrade documentation before upgrading [`services.zitadel`](#opt-services.zitadel.enable):
+  - CockroachDB is no longer supported since 3.0.0. Upstream describes moving to PostgreSQL in its [mirror guide](https://zitadel.com/docs/self-hosting/manage/cli/mirror).
+  - For the step to 4.x, upstream's [v3 to v4 upgrade guide](https://zitadel.com/docs/self-hosting/manage/upgrade-v3-to-v4) recommends to "Upgrade to the latest **v3.4.x** (at least **v3.4.1**)" first. Technical advisory [A-10017](https://zitadel.com/docs/support/advisory/a10017) states that upgrading to v4 without previously enabling OIDC web keys "can invalidate existing JWTs", and that "Users may be forced to re-authenticate".
+  - The package includes the [proposed fix](https://github.com/zitadel/zitadel/pull/13040) for [zitadel/zitadel#13039](https://github.com/zitadel/zitadel/issues/13039), without which `zitadel setup` fails on databases created by 2.71.x.
+
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->

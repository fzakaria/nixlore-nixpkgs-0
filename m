From: "Salva HG" <salva.hg@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cosmic: add oo7 migration to release notes
Date: Thu, 09 Jul 2026 03:26:05 +0000
Message-ID: <539810.patch.4dc1e59e52a4@nixpkgs.nixlore.dev>
In-Reply-To: <539810@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810/commits/4dc1e59e52a476a76cd5bd2dd4039c952c5a93a6
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 0f0c252654b1..04e9eaf2aaf7 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -156,3 +156,8 @@
   - Please note that Nextcloud prohibits skipping major versions while upgrading. You can upgrade to specific versions by declaring `services.nextcloud.package = pkgs.nextcloud33;`.
 
 - `trilium-desktop` and `trilium-server` have been updated to 0.104.0. This release includes security hardening fixes that may break functionality. [See upstream release note for details](https://github.com/TriliumNext/Trilium/releases/tag/v0.104.0).
+
+- The COSMIC DE module has been updated to use `oo7` instead of `gnome-keyring` as the default Secret Service provider. Current keyrings should be automatically migrated to use oo7's specification. A successfully migrated keyring will leave behind the old keyring under the name `<keyring-name>.stamp`, letting you restore previous functionality by rolling back to `gnome-keyring` or manually delete old user data.
+  Rollback can be done by setting the following options:
+  `services.gnome.gnome-keyring.enable = true`
+  and `services.oo7.enable = false`

From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc: add Vikunja 1.0.0 breaking-change note
Date: Mon, 02 Feb 2026 14:31:07 +0000
Message-ID: <486294.patch.860b14e63c0a@nixpkgs.nixlore.dev>
In-Reply-To: <486294@nixpkgs.nixlore.dev>
References: <486294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486294/commits/860b14e63c0a7f7c86c7ff95787298c2c93133a5
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2605.section.md | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index ba453437ea8b..6cf6e5f1c1d1 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -127,6 +127,17 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
 
 - `geph` package's built-in GUI `geph5-client-gui` has been [removed](https://github.com/geph-official/geph5/commit/f2221fb8386312daf2cef05483ebb353ff48bdb4) by the upstream. All users who wish to continue using the GUI should install the `gephgui-wry`, which is consistent with the official release version.
 
+- `services.vikunja` has been updated to Vikunja [v1.0.0](https://vikunja.io/changelog/whats-new-in-vikunja-1.0.0/), which introduces multiple breaking changes.
+  Notable breaking changes:
+  - CORS is enabled by default. The module now sets
+    `services.vikunja.settings.service.publicurl` by default. Custom overrides must ensure it is
+    set or disable CORS, otherwise Vikunja will fail to start.
+  - API route and response changes may affect integrations.
+  - Configuration format and option changes require review of existing settings (including OpenID
+    provider configuration and metrics/log settings).
+  - SQLite paths are now relative to `service.rootpath` unless absolute. Startup now validates file
+    storage and OAuth providers.
+
 ## Other Notable Changes {#sec-release-26.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->

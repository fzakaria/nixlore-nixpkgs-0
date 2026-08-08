From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: do not allow lossy silent downgrades
Date: Sat, 08 Aug 2026 14:15:53 +0000
Message-ID: <550497.patch.73e297c4a04c@nixpkgs.nixlore.dev>
In-Reply-To: <550497@nixpkgs.nixlore.dev>
References: <550497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550497/commits/73e297c4a04cc04d0856f23c8973e2c4c075ef91
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just lost my cookies and container state due to accidental rollback of
Firefox. I had snapshots, so I'm fine, but firefox should *not* be doing that.
The user should explicitly opt into this by either setting that env var
themselves or by using `-allow-downgrade`; as upstream intends.

This partially reverts 87e261843c4236c541ee0113988286f77d2fa1ee.

I made this an overrideable option since this would be quite annoying to
override otherwise in case people actually want it to behave like that.
---
 nixos/doc/manual/release-notes/rl-2611.section.md         | 5 +++++
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 7 ++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 850007a70f66..0439b16862a3 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -95,6 +95,11 @@
   - The full-text search backend changed from Whoosh to Tantivy. The search index is rebuilt automatically on the first start after upgrading, which can take a while for large document sets.
   - Some settings changed or were removed (for example, an external database now needs an explicit `PAPERLESS_DBENGINE`); review your `services.paperless.settings` against the migration guide.
 
+- `firefox` no longer defaults to allowing silent downgrades that can lead to loss of important browser state.
+  This matches the behaviour which upstream Firefox has intended since version 67.
+  In case of an intended or necessary downgrade, users are advised to use the [`-allow-downgrade` CLI argument](https://wiki.mozilla.org/Firefox/CommandLineOptions#-allow-downgrade) or `MOZ_ALLOW_DOWNGRADE=1` environment variable to accept the risk of data loss and continue using the profile.
+  Users who frequently downgrade Firefox versions can use the `allowDowngrade` override to restore the previous behaviour of setting the environment variable by default.
+
 - `services.alps` has been rewritten, see [upstream repository](https://github.com/migadu/alps) for configuration.
 
 - Support for the legacy U‐Boot image format has been removed from the initrd generators, as it is deprecated upstream and no longer used by any platform in Nixpkgs.
diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 951d09baa4f9..3093a475aa35 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -85,6 +85,10 @@ let
       libName ? browser.libName or applicationName, # Important for tor package or the like
       nixExtensions ? null,
       hasMozSystemDirPatch ? (lib.hasPrefix "firefox" pname && !lib.hasSuffix "-bin" pname),
+      # Using a profile last written to by a newer version of firefox is
+      # possible in many cases but can lead to partial data loss without
+      # warning. This flag allows opting into that behaviour.
+      allowDowngrade ? false,
     }:
 
     let
@@ -329,7 +333,8 @@ let
         "--set"
         "MOZ_LEGACY_PROFILES"
         "1"
-
+      ]
+      ++ lib.optionals allowDowngrade [
         "--set"
         "MOZ_ALLOW_DOWNGRADE"
         "1"

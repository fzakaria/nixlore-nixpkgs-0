From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpv: fix collision tests
Date: Tue, 27 Jan 2026 20:44:58 +0000
Message-ID: <484501.patch.a14dc9ae7420@nixpkgs.nixlore.dev>
In-Reply-To: <484501@nixpkgs.nixlore.dev>
References: <484501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484501/commits/a14dc9ae7420792e8dd769a327ccb998e89b99da
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. `youtube-quality` has been replaced and isn't packaged. Evaluating this
attribute throws an error.
2. `modernx-zydezu` conflicts with `modernx`.
---
 nixos/doc/manual/release-notes/rl-2605.section.md | 2 --
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 pkgs/by-name/mp/mpv/package.nix                   | 6 ++++++
 3 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 7a84a0d235bc..4ab5e4826e6f 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -128,8 +128,6 @@
 
 - [cocoon](https://github.com/haileyok/cocoon), a PDS (personal data server) that is an alternative to the Bluesky PDS. Available as [services.cocoon](#opt-services.cocoon.enable).
 
-- [mpv](https://mpv.io/), a general-purpose media player. Available as [programs.mpv](#opt-programs.mpv.enable).
-
 - [Ente Auth](https://ente.io/auth/), an open source 2FA authenticator, with end-to-end encrypted backups. Available as [programs.ente-auth](#opt-programs.ente-auth.enable).
 
 - [linkding](https://linkding.link/), a self-hosted bookmark manager designed to be minimal, fast, and easy to set up. Available as [services.linkding](#opt-services.linkding.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b0df63100530..b124d3ebafc9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -18,6 +18,8 @@
 
 - [CastSponsorSkip](https://github.com/gabe565/CastSponsorSkip/), skips YouTube sponsorships (and sometimes ads) on all local Google Cast devices.
 
+- [mpv](https://mpv.io/), a general-purpose media player. Available as [programs.mpv](#opt-programs.mpv.enable).
+
 - [Stump](https://www.stumpapp.dev/), a free and open source comics, manga and digital book server with OPDS support. Available as [services.stump](#opt-services.stump.enable).
 
 - [FlapAlerted](https://github.com/Kioubit/FlapAlerted), detects BGP flapping events and provides statistics based on BGP update messages. Available as [services.flap-alerted](#opt-services.flap-alerted.enable).
diff --git a/pkgs/by-name/mp/mpv/package.nix b/pkgs/by-name/mp/mpv/package.nix
index d08eaaae4562..c6961bfd1edf 100644
--- a/pkgs/by-name/mp/mpv/package.nix
+++ b/pkgs/by-name/mp/mpv/package.nix
@@ -117,6 +117,12 @@ symlinkJoin {
   passthru.tests.mpv-scripts-should-not-collide = buildEnv {
     name = "mpv-scripts-env";
     paths = lib.pipe mpvScripts [
+      (lib.flip lib.removeAttrs [
+        # Deprecated (intentionally throws when evaluating)
+        "youtube-quality"
+        # Collides with modernx
+        "modernx-zydezu"
+      ])
       # filters "override" "overrideDerivation" "recurseForDerivations"
       (lib.filterAttrs (key: script: lib.isDerivation script))
       # replaces unfree and meta.broken scripts with decent placeholders

From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] liquibase: use the release endpoint to update
Date: Wed, 19 Aug 2026 23:28:13 +0000
Message-ID: <554516.patch.945a1c9e50af@nixpkgs.nixlore.dev>
In-Reply-To: <554516@nixpkgs.nixlore.dev>
References: <554516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554516/commits/945a1c9e50af7eab0e3061578674c4c4e4131ee7
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gitUpdater walked the tags, and liquibase's tags do not support
that: a bogus 10.10.10, release candidates the '-beta' ignore pattern
never matched, and the occasional tag with no release behind it --
v5.0.4 exists right now while the latest release is v5.0.3, so the next
run would have bumped to a tarball that does not exist.

nix-update's --use-github-releases asks the release listing instead,
where upstream curates what is current, so prereleases and bare tags
never appear. github-copilot-cli and powertop-macos fetch their release
tarballs the same way.

The ignoredVersions entry for 5.0.0 goes with it, but the concern behind
it does not: that entry was keeping us on the Apache-2.0 line, which the
preceding commit now expresses as a licence rather than as a version
blacklist.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/li/liquibase/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/liquibase/package.nix b/pkgs/by-name/li/liquibase/package.nix
index 6740e8eb4aee..484bd5289d3b 100644
--- a/pkgs/by-name/li/liquibase/package.nix
+++ b/pkgs/by-name/li/liquibase/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  gitUpdater,
+  nix-update-script,
   jre,
   makeWrapper,
   mysqlSupport ? true,
@@ -77,14 +77,9 @@ stdenv.mkDerivation (finalAttrs: {
       chmod +x $out/bin/liquibase
     '';
 
-  passthru.updateScript = gitUpdater {
-    url = "https://github.com/liquibase/liquibase";
-    rev-prefix = "v";
-    # The latest versions are in the 4.xx series.  I am not sure where
-    # 10.10.10 and 5.0.0 came from, though it appears like they are
-    # for the commercial product.
-    ignoredVersions = "10.10.10|5.0.0|.*-beta.*";
-  };
+  # Upstream tags things it never releases -- v5.0.4 exists right now with no
+  # release behind it -- so ask the release endpoint rather than the tags.
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
 
   meta = {
     description = "Version Control for your database";

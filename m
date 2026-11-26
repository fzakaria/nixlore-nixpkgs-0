From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rasdaemon: 0.8.4 -> 0.8.5
Date: Thu, 26 Nov 2026 03:46:10 +0000
Message-ID: <593421.patch.ffcac204f687@nixpkgs.nixlore.dev>
In-Reply-To: <593421@nixpkgs.nixlore.dev>
References: <593421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593421/commits/ffcac204f687b5d1dd0541f8692ad8535c37d580
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mchehab/rasdaemon/compare/v0.8.4...v0.8.5

Changelog: https://github.com/mchehab/rasdaemon/releases/tag/v0.8.5

(cherry picked from commit d39440d27c78909cf2ee10a8fb75e60f591d9bb4)

Reason: Kernel 6.17 enables `CONFIG_TRACEFS_AUTOMOUNT_DEPRECATED`: https://github.com/gregkh/linux/commit/9ba817fb7c6afd3c86a6d4c3b822924b87ef0348, and `nixos-26.05` using kernel 6.18 as the `pkgs.linux_default` in #485549, as a result without commit https://github.com/mchehab/rasdaemon/commit/649372a6f06be9c79277574cf9b6ac9939b82217 of https://github.com/mchehab/rasdaemon/pull/231 that appeared in `0.8.5`, `rasdaemon` would always fails to start and logging `Can't locate a mounted debugfs`: https://github.com/mchehab/rasdaemon/issues/227 due to `/sys/kernel/debug/tracing` is deprecated.
---
 pkgs/by-name/ra/rasdaemon/package.nix               |  9 ++-------
 ..._fix_invalid_column_in_signal_events_query.patch | 13 -------------
 2 files changed, 2 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/ra/rasdaemon/ras-mc-ctl_fix_invalid_column_in_signal_events_query.patch

diff --git a/pkgs/by-name/ra/rasdaemon/package.nix b/pkgs/by-name/ra/rasdaemon/package.nix
index c8756368c802..c5e50ed8f49c 100644
--- a/pkgs/by-name/ra/rasdaemon/package.nix
+++ b/pkgs/by-name/ra/rasdaemon/package.nix
@@ -17,20 +17,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rasdaemon";
-  version = "0.8.4";
+  version = "0.8.5";
 
   src = fetchFromGitHub {
     owner = "mchehab";
     repo = "rasdaemon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rk4CZrWQRe2wsx8/eXP0BIeaU/Gxmcb+Kry5F8t4YKQ=";
+    hash = "sha256-CN9fSo7CQFkbpxPRwFSNJovTJBAjqEhqQzwHfYirGmo=";
   };
 
-  patches = [
-    # https://github.com/mchehab/rasdaemon/pull/246
-    ./ras-mc-ctl_fix_invalid_column_in_signal_events_query.patch
-  ];
-
   strictDeps = true;
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/ra/rasdaemon/ras-mc-ctl_fix_invalid_column_in_signal_events_query.patch b/pkgs/by-name/ra/rasdaemon/ras-mc-ctl_fix_invalid_column_in_signal_events_query.patch
deleted file mode 100644
index 88facf5c6001..000000000000
--- a/pkgs/by-name/ra/rasdaemon/ras-mc-ctl_fix_invalid_column_in_signal_events_query.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/util/ras-mc-ctl.in b/util/ras-mc-ctl.in
-index b00c9c1..e56402b 100755
---- a/util/ras-mc-ctl.in
-+++ b/util/ras-mc-ctl.in
-@@ -2497,7 +2497,7 @@ sub errors
- 
-     # SIGNAL event
-     if ($has_signal == 1) {
--	$query = "select id, timestamp, signal, errorno, code, comm, pid, grp, res from signal_event$conf{opt}{since} order by id";
-+	$query = "select id, timestamp, sig, errorno, code, comm, pid, grp, res from signal_event$conf{opt}{since} order by id";
- 	$query_handle = $dbh->prepare($query);
- 	$query_handle->execute();
- 	$query_handle->bind_columns(\($id, $timestamp, $signal, $errorno, $code, $comm, $pid, $grp, $res));

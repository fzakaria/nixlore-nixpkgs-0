From: =?utf-8?q?Christopher_M=C3=BChl?= <toki@toph.so>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] herdr-desktop: run the tests as a debug build
Date: Wed, 11 Nov 2026 08:07:48 +0000
Message-ID: <586601.patch.502613d8d70b@nixpkgs.nixlore.dev>
In-Reply-To: <586601@nixpkgs.nixlore.dev>
References: <586601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586601/commits/502613d8d70bc0b9b2416f58cc7174a792e8ebaa
X-GitHub-Login: tophcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/he/herdr-desktop/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/he/herdr-desktop/package.nix b/pkgs/by-name/he/herdr-desktop/package.nix
index 7b5e75e793f1..904d15f51225 100644
--- a/pkgs/by-name/he/herdr-desktop/package.nix
+++ b/pkgs/by-name/he/herdr-desktop/package.nix
@@ -156,12 +156,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  # Upstream tests debug builds: some tests read element bounds that GPUI
+  # records only with debug assertions on.
+  checkType = "debug";
+
   checkFlags = [
-    # Read element bounds that only debug builds record.
-    "--skip=window::tests::fitted_popups_use_their_rendered_size_at_the_window_edge"
-    "--skip=terminal::tests::each_terminal_keeps_its_find_bar_inside_its_own_pane"
-    "--skip=terminal::tests::find_bar_chevrons_step_older_up_and_newer_down"
-    "--skip=terminal::tests::shipped_find_binding_opens_search_but_ctrl_f_reaches_the_program"
     # Clears PATH to /usr/bin:/bin and runs /usr/bin/printf under an
     # interactive /bin/sh; the sandbox has no /usr/bin, and its /bin/sh is
     # BusyBox, which greets with a banner.

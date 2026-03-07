From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fetchtorrent: actually emit flatten warnings
Date: Sat, 07 Mar 2026 00:11:00 +0000
Message-ID: <497402.patch.a59ff0d1231d@nixpkgs.nixlore.dev>
In-Reply-To: <497402@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402/commits/a59ff0d1231d6773e5a1ce377b722e888f29ac68
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, they were let-bound to a `warnings` variable, but never used.
---
 pkgs/build-support/fetchtorrent/default.nix | 75 ++++++++++-----------
 1 file changed, 35 insertions(+), 40 deletions(-)

diff --git a/pkgs/build-support/fetchtorrent/default.nix b/pkgs/build-support/fetchtorrent/default.nix
index 36ace6b9e2a8..ae411881c7c9 100644
--- a/pkgs/build-support/fetchtorrent/default.nix
+++ b/pkgs/build-support/fetchtorrent/default.nix
@@ -73,45 +73,6 @@ let
     kill $PPID
   '';
   jsonConfig = (formats.json { }).generate "jsonConfig" config;
-
-  # https://github.com/NixOS/nixpkgs/issues/432001
-  #
-  # For a while, the transmission backend would put the downloaded torrent in
-  # the output directory, but whether the rqbit backend would put the output in
-  # the output directory or a subdirectory depended on the version of rqbit.
-  # We want to standardise on a single behaviour, but give users of
-  # fetchtorrent with the rqbit backend some warning that the behaviour might
-  # be unexpected, particularly since we can't know what behaviour users might
-  # be expecting at this point, and they probably wouldn't notice a change
-  # straight away because the results are fixed-output derivations.
-  #
-  # This warning was introduced for 25.11, so we can remove handling of the
-  # `flatten` argument once that release is no longer supported.
-  warnings =
-    if backend == "rqbit" && flatten == null then
-      [
-        ''
-          `fetchtorrent` with the rqbit backend may or may not have the
-          downloaded files stored in a subdirectory of the output directory.
-          Verify which behaviour you need, and set the `flatten` argument to
-          `fetchtorrent` accordingly.
-
-          The `flatten = false` behaviour will still produce a warning, as this
-          behaviour is deprecated.  It is only available with the "rqbit" backend
-          to provide temporary support for users who are relying on the
-          previous incorrect behaviour.  For a warning-free evaluation, use
-          `flatten = true`.
-        ''
-      ]
-    else if flatten == false then
-      [
-        ''
-          `fetchtorrent` with `flatten = false` is deprecated and will be
-          removed in a future release.
-        ''
-      ]
-    else
-      [ ];
 in
 assert lib.assertMsg (config != { } -> backend == "transmission") ''
   json config for configuring fetchtorrent only works with the transmission backend
@@ -129,7 +90,41 @@ runCommand name
       if (backend == "transmission") then
         [ transmission_4 ]
       else if (backend == "rqbit") then
-        [ rqbit ]
+        lib.warnIf (flatten != true) (
+          # https://github.com/NixOS/nixpkgs/issues/432001
+          #
+          # For a while, the transmission backend would put the downloaded torrent in
+          # the output directory, but whether the rqbit backend would put the output in
+          # the output directory or a subdirectory depended on the version of rqbit.
+          # We want to standardise on a single behaviour, but give users of
+          # fetchtorrent with the rqbit backend some warning that the behaviour might
+          # be unexpected, particularly since we can't know what behaviour users might
+          # be expecting at this point, and they probably wouldn't notice a change
+          # straight away because the results are fixed-output derivations.
+          #
+          # This warning was introduced for 25.11, so we can remove handling of the
+          # `flatten` argument once that release is no longer supported.
+          if flatten == null then
+            ''
+              `fetchtorrent` with the rqbit backend may or may not have the
+              downloaded files stored in a subdirectory of the output directory.
+              Verify which behaviour you need, and set the `flatten` argument to
+              `fetchtorrent` accordingly.
+
+              The `flatten = false` behaviour will still produce a warning, as this
+              behaviour is deprecated.  It is only available with the "rqbit" backend
+              to provide temporary support for users who are relying on the
+              previous incorrect behaviour.  For a warning-free evaluation, use
+              `flatten = true`.
+            ''
+          else if flatten == false then
+            ''
+              `fetchtorrent` with `flatten = false` is deprecated and will be
+              removed in a future release.
+            ''
+          else
+            throw "invalid value for flatten: must be true, false, or null"
+        ) [ rqbit ]
       else
         throw "rqbit or transmission are the only available backends for fetchtorrent"
     );

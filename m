From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.swh-scheduler: disable flaky tests on `aarch64-linux`
Date: Sun, 22 Nov 2026 20:13:58 +0000
Message-ID: <591830.patch.7d6367d1c092@nixpkgs.nixlore.dev>
In-Reply-To: <591830@nixpkgs.nixlore.dev>
References: <591830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591830/commits/7d6367d1c09222da7495808680ca814b6dedac0d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/swh-scheduler/default.nix  | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/development/python-modules/swh-scheduler/default.nix b/pkgs/development/python-modules/swh-scheduler/default.nix
index be420793196f..a642331aa18a 100644
--- a/pkgs/development/python-modules/swh-scheduler/default.nix
+++ b/pkgs/development/python-modules/swh-scheduler/default.nix
@@ -94,6 +94,31 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     "test_setup_log_handler_with_env_configuration"
     "test_task_exception"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) [
+    # > assert elapsed < limit, f"{statement} took {elapsed:.2f} s"
+    # AssertionError: locale._simplify_split_align('j ' + 'ﷺ ' * 24000, settings) took 1.28 s
+    "test_align_words_added_by_normalization"
+    # > assert elapsed < limit, f"{statement} took {elapsed:.2f} s"
+    # AssertionError: search_dates('j ' + 'ﷺ ' * 24000, languages=['en']) took 5.02 s
+    "test_search_dates_words_added_by_normalization"
+    # > assert elapsed < limit, f"{statement} took {elapsed:.2f} s"
+    # AssertionError: locale._break_standalone_marks('j' + '´' * 200000) took 2.52 s
+    "test_break_standalone_marks"
+    # > assert elapsed < limit, f"{statement} took {elapsed:.2f} s"
+    # AssertionError: locale._simplify_split_align('j' + '´' * 100000, settings) took 1.71 s
+    "test_align_words_added_by_breaking_marks"
+    # > assert elapsed < limit, f"{statement} took {elapsed:.2f} s"
+    # AssertionError: search_dates('j' + '´' * 48000, languages=['en']) took 3.54 s
+    "test_search_dates_words_added_by_breaking_marks"
+    # > assert elapsed < limit, f"{statement} took {elapsed:.2f} s"
+    # AssertionError: locale.translate(sanitize_date('1' + ' !' * 48000 + 'of!' * (48000 // 3)), settings=settings) took 2.57 s
+    "test_translate_run_of_separators_then_skip_words_is_linear"
+    # > assert elapsed < limit, f"{statement} took {elapsed:.2f} s"
+    # AssertionError: dateparser.parse('1' + ' !' * 24000 + 'of!' * (24000 // 3)) took 2.52 s
+    # assert (114.5654826 - 114.19874908) < 0.3
+    #  +  where 114.5654826 = process_time()
+    "test_long_run_of_spaces_after_a_date"
   ];
 
   meta = {

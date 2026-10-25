From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupatch: 2.8 -> 2.8.1
Date: Sun, 25 Oct 2026 00:57:50 +0000
Message-ID: <578579.patch.c0d41caac2f1@nixpkgs.nixlore.dev>
In-Reply-To: <578579@nixpkgs.nixlore.dev>
References: <578579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578579/commits/c0d41caac2f1164efbc8a0b75297e5e93f47aadf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/gn/gnupatch/CVE-2026-56288.patch | 72 -------------------
 pkgs/by-name/gn/gnupatch/CVE-2026-56289.patch | 33 ---------
 pkgs/by-name/gn/gnupatch/package.nix          | 13 +---
 3 files changed, 2 insertions(+), 116 deletions(-)
 delete mode 100644 pkgs/by-name/gn/gnupatch/CVE-2026-56288.patch
 delete mode 100644 pkgs/by-name/gn/gnupatch/CVE-2026-56289.patch

diff --git a/pkgs/by-name/gn/gnupatch/CVE-2026-56288.patch b/pkgs/by-name/gn/gnupatch/CVE-2026-56288.patch
deleted file mode 100644
index 00495586e74d..000000000000
--- a/pkgs/by-name/gn/gnupatch/CVE-2026-56288.patch
+++ /dev/null
@@ -1,72 +0,0 @@
-From e6d6a4e021660679d7fc9150f981d4920f722313 Mon Sep 17 00:00:00 2001
-From: Paul Eggert <eggert@cs.ucla.edu>
-Date: Tue, 21 Apr 2026 10:05:02 -0700
-Subject: Avoid null pointer derefence with bad hunks
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-Problem reported by Michał Majchrowicz.
-* src/pch.c (another_hunk): Keep chars_read positive
-even with malformed hunks.
----
- src/pch.c | 15 ++++++++++-----
- 1 file changed, 10 insertions(+), 5 deletions(-)
-
-diff --git a/src/pch.c b/src/pch.c
-index e1319db..b83253c 100644
---- a/src/pch.c
-+++ b/src/pch.c
-@@ -1694,7 +1694,8 @@ another_hunk (enum diff difftype, bool rev)
- 		    p_end = filldst-1;
- 		    malformed ();
- 		}
--		chars_read -= fillsrc == p_ptrn_lines && incomplete_line ();
-+		chars_read -= (1 < chars_read && fillsrc == p_ptrn_lines
-+			       && incomplete_line ());
- 		p_Char[fillsrc] = ch;
- 		p_line[fillsrc] = s;
- 		p_len[fillsrc++] = chars_read;
-@@ -1711,7 +1712,8 @@ another_hunk (enum diff difftype, bool rev)
- 		    malformed ();
- 		}
- 		context++;
--		chars_read -= fillsrc == p_ptrn_lines && incomplete_line ();
-+		chars_read -= (1 < chars_read && fillsrc == p_ptrn_lines
-+			       && incomplete_line ());
- 		p_Char[fillsrc] = ch;
- 		p_line[fillsrc] = s;
- 		p_len[fillsrc++] = chars_read;
-@@ -1725,7 +1727,8 @@ another_hunk (enum diff difftype, bool rev)
- 		    p_end = fillsrc-1;
- 		    malformed ();
- 		}
--		chars_read -= filldst == p_end && incomplete_line ();
-+		chars_read -= (1 < chars_read && filldst == p_end
-+			       && incomplete_line ());
- 		p_Char[filldst] = ch;
- 		p_line[filldst] = s;
- 		p_len[filldst++] = chars_read;
-@@ -1808,7 +1811,8 @@ another_hunk (enum diff difftype, bool rev)
- 	      fatal (("'<' followed by space or tab expected"
- 		      " at line %td of patch"),
- 		     p_input_line);
--	    chars_read -= 2 + (i == p_ptrn_lines && incomplete_line ());
-+	    chars_read -= 2 + (3 < chars_read && i == p_ptrn_lines
-+			       && incomplete_line ());
- 	    p_len[i] = chars_read;
- 	    p_line[i] = savebuf (patchbuf + 2, chars_read);
- 	    p_Char[i] = '-';
-@@ -1833,7 +1837,8 @@ another_hunk (enum diff difftype, bool rev)
- 	      fatal (("'>' followed by space or tab expected"
- 		      " at line %td of patch"),
- 		     p_input_line);
--	    chars_read -= 2 + (i == p_end && incomplete_line ());
-+	    chars_read -= 2 + (3 < chars_read && i == p_end
-+			       && incomplete_line ());
- 	    p_len[i] = chars_read;
- 	    p_line[i] = savebuf (patchbuf + 2, chars_read);
- 	    p_Char[i] = '+';
--- 
-cgit v1.3
-
diff --git a/pkgs/by-name/gn/gnupatch/CVE-2026-56289.patch b/pkgs/by-name/gn/gnupatch/CVE-2026-56289.patch
deleted file mode 100644
index 19a228726ff0..000000000000
--- a/pkgs/by-name/gn/gnupatch/CVE-2026-56289.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From faba04ef4f2b410257f76c1b9dc85e350929c4b9 Mon Sep 17 00:00:00 2001
-From: Paul Eggert <eggert@cs.ucla.edu>
-Date: Tue, 21 Apr 2026 13:16:10 -0700
-Subject: Don’t infloop on null ranges
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-Problem reported by Michał Majchrowicz.
-* src/patch.c (locate_hunk): Don’t attempt to optimize
-matches of a null range.  Instead, apply all the checks
-we apply to non-null ranges.
----
- src/patch.c | 3 ---
- 1 file changed, 3 deletions(-)
-
-diff --git a/src/patch.c b/src/patch.c
-index 16aa5f5..0985af0 100644
---- a/src/patch.c
-+++ b/src/patch.c
-@@ -1170,9 +1170,6 @@ locate_hunk (idx_t fuzz)
-     ptrdiff_t max_offset = MAX (max_pos_offset, max_neg_offset);
-     ptrdiff_t min_offset;
- 
--    if (!pat_lines)			/* null range matches always */
--	return first_guess;
--
-     /* Do not try lines <= 0.  */
-     if (first_guess <= max_neg_offset)
- 	max_neg_offset = first_guess - 1;
--- 
-cgit v1.3
-
diff --git a/pkgs/by-name/gn/gnupatch/package.nix b/pkgs/by-name/gn/gnupatch/package.nix
index 7350143d877e..b52a9cedee7e 100644
--- a/pkgs/by-name/gn/gnupatch/package.nix
+++ b/pkgs/by-name/gn/gnupatch/package.nix
@@ -13,22 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "patch";
-  version = "2.8";
+  version = "2.8.1";
 
   src = fetchurl {
     url = "mirror://gnu/patch/patch-${finalAttrs.version}.tar.xz";
-    hash = "sha256-+Hzuae7CtPy/YKOWsDCtaqNBXxkqpffuhMrV4R9/WuM=";
+    hash = "sha256-MkDHlZxTR8jtNH48QgHAM3v0JA1c8J1oiJ5Y7qujDhc=";
   };
 
-  patches = [
-    # Avoid a null pointer dereference with bad hunks.
-    # https://cgit.git.savannah.gnu.org/cgit/patch.git/commit/?id=e6d6a4e021660679d7fc9150f981d4920f722313
-    ./CVE-2026-56288.patch
-    # Do not loop forever on null ranges.
-    # https://cgit.git.savannah.gnu.org/cgit/patch.git/commit/?id=faba04ef4f2b410257f76c1b9dc85e350929c4b9
-    ./CVE-2026-56289.patch
-  ];
-
   # This test is filesystem-dependent - observed failing on ZFS.
   # It is also just plain flaky: it has been observed failing about 10%
   # of the time on btrfs and ext4 too.

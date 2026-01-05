From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libthai: 0.1.29 -> 0.1.30
Date: Mon, 05 Jan 2026 09:03:47 +0000
Message-ID: <476436.c3709516386@nixpkgs.nixlore.dev>
In-Reply-To: <476436@nixpkgs.nixlore.dev>
References: <476436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476436#issuecomment-3709516386
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changelog here](https://github.com/tlwg/libthai/blob/master/ChangeLog).
```
2026-01-02  Theppitak Karoonboonyanan  <theppitak@gmail.com>

	* NEWS:
	=== Version 0.1.30 ===

2026-01-02  Theppitak Karoonboonyanan  <theppitak@gmail.com>

	Update COPYING from GNU Project.

	* COPYING:
	  - Update to the latest version of the LGPL-2.1 text
	    from the GNU project, where FSF postal address has been
	    replaced with web site URL.
	    https://www.gnu.org/licenses/old-licenses/lgpl-2.1.txt

2026-01-02  Theppitak Karoonboonyanan  <theppitak@gmail.com>

	Update library versioning.

	* configure.ac:
	  - Bump LT_REVISION (1 -> 2) to reflect code change.

2026-01-02  Theppitak Karoonboonyanan  <theppitak@gmail.com>

	Update Doxyfile for doxygen 1.15.0.

	* doc/Doxyfile.in:
	  - Apply 'doxygen -u'.
	* configure.ac:
	  - Bump doxygen required version.

2026-01-01  Theppitak Karoonboonyanan  <theppitak@gmail.com>

	Clarify license as LGPL-2.1+.

	* README:
	  - Replace the "License" section with the contents suggested
	    at the end of LGPL, for clarity that it's under LGPL-2.1+.

	Fixes #34.

2026-01-01  Theppitak Karoonboonyanan  <theppitak@gmail.com>

	Update word break dictionary

	* data/tdict-common.txt:
	* data/tdict-science.txt:
	  - Add words.

2025-11-28  Theppitak Karoonboonyanan  <theppitak@gmail.com>

	Move "thbrk-utils.h" to a separate location

	As "thbrk-utils.h" is now used by other modules than "thbrk",
	let's move it to a separate "utils" module and allow
	C sources to include it as "utils/priv-utils.h".

	* src/thbrk/thbrk-utils.h -> src/utils/priv-utils.h:
	* configure.ac, src/Makefile.am, +src/utils/Makefile.am:
	  - Move thbrk/thbrk-utils.h to a seperate "utils" module.
	  - Rename the double-inclusion prevention macro accordingly.

	* src/thbrk/Makefile.am
	* src/thcell/Makefile.am
	* src/thcoll/Makefile.am
	* src/thctype/Makefile.am
	* src/thinp/Makefile.am
	* src/thrend/Makefile.am
	* src/thstr/Makefile.am
	* src/thwbrk/Makefile.am
	* src/thwchar/Makefile.am
	* src/thwctype/Makefile.am
	* src/thwstr/Makefile.am
	  - Add "$(top_srcdir)/src" to the include path.

	* src/thbrk/brk-common.c:
	* src/thbrk/brk-maximal.c:
	* src/thbrk/thbrk.c:
	* src/thwstr/thwstr.c:
	  - Change inclusion clauses to the new one.

2025-11-28  Theppitak Karoonboonyanan  <theppitak@gmail.com>

	Fix possible dereference of NULL pointer in th_wthaichunk()

	As caught by GCC analyzer,

	* src/thwstr/thwstr.c (th_wnormalize):
	  - Handle malloc() failures before the NULL pointers are finally
	    dereferenced in th_wthaichunk().

2025-11-27  Theppitak Karoonboonyanan  <theppitak@gmail.com>

	Fix possible dereference of NULL pointer

	As detected by GCC analyzer,

	* src/thbrk/brk-common.c:
	  - (full_path): guard sprintf() against NULL 'full_path_buff'.
	  - (brk_load_default_dict): guard against NULL 'path'.

2025-11-27  Marc Mutz <@marcmutz@github.com>

	Fix integer truncation in th_{tis2uni,uni2tis}_line

	The size_t n parameter was narrowed to an int left variable,
	which is wrong on 64-bit platforms, as callers expect
	min(n, strlen(s) + 1) result characters to be written
	(incl. the terminating NUL), yet, due to the truncation,
	at most n mod 2^31 characters are written, which may be 0,
	if n is size_t(INT_MAX) + .

	Fix by making the left variable also be of type size_t.
	This is safe, as each --left is protected by a left > 1 check,
	so the value can never become negative.

	We can't fix the return type, that would be incompatible with
	existing users, but users don't need the return value: it's easily
	calculated as min(n - 1, strlen(s)). Add a FIXME comment nonetheless,
	for when compatibility can be broken, and use saturation arithmetic
	instead of modular arithmetic to avoid the pseudo-random return value.

	Amend the documentation accordingly.

	* src/thwchar/thwchar.c:
	  - th_tis2uni_line, th_uni2tis_line:
	    - Redefine type of 'left' as size_t.
	    - Handle int overflow on the return value.
	    - Update documentation.

2025-11-27  Theppitak Karoonboonyanan  <theppitak@gmail.com>

	Fix utf-8 char pointer type warnings in test_thbrk

	* tests/test_thbrk.c:
	  - Add u8char_t typedef.
	  - struct _Sample: redeclare str and ins_str as u8char_t pointers.
	  - utf8_to_tis, tis_to_utf8: make utf-8 args u8char_t pointers.
	  - test_samples:
	    - Redefine utf8_str as u8char_t array.
	    - Cast utf-8 strings to char pointers to satisfy strcmp().

2025-11-27  Theppitak Karoonboonyanan  <theppitak@gmail.com>

	Resore BestBrk::n_brk_pos

	Although it's unused for now, let's still keep brk_pos
	allocation size for future use when needed.

	* src/thbrk/brk-maximal.c:
	  - BestBrk::n_brk_pos: restore as size_t type.
	  - best_brk_new: restore old BestBrk::n_brk_pos initialization.

2025-11-27  Marc Mutz <@marcmutz@github.com>

	Fix narrowing size_t to int in BestBrk

	* src/thbrk/brk-maximal.c:
	  - BestBrk::n_brk_pos: remove unused field.
	  - best_brk_new: port to size_t.

2025-11-26  Marc Mutz <@marcmutz@github.com>

	brk_root_pool: port to size_t

	All callers (brk_recover_try() and brk_maximal_do_impl()),
	pass size_t variables, so don't narrow.

	* src/thbrk/brk-maximal.c:
	  - BrkShot::n_brk_pos: type int -> size_t.
	  - brk_root_pool: type of pos_size arg, int -> size_t

2025-11-24  Theppitak Karoonboonyanan  <theppitak@gmail.com>

	Check Doxygen version without autoconf-archive.

	* configure.ac:
	  - Check Doxygen version using AS_VERSION_COMPARE from within
	    autoconf instead of AX_COMPARE_VERSION from autoconf-archive.
	* INSTALL:
	  - Drop autoconf-archive requirement from documentation.

2025-07-03  Theppitak Karoonboonyanan <theppitak@gmail.com>

	Update word break dictionaries

	* data/tdict-city.txt:
	* data/tdict-common.txt:
	* data/tdict-geo.txt:
	* data/tdict-history.txt:
	* data/tdict-proper.txt:
	* data/tdict-science.txt:
	* data/tdict-spell.txt:
	  - Add words.

	* data/tdict-science.txt:
	  - Remove คลอโรฟิลล์, duplicated with -std.

2025-07-03  Theppitak Karoonboonyanan <theppitak@gmail.com>

	Move common typo from -common to -spell

	* data/tdict-common.txt:
	* data/tdict-spell.txt:
	  - Move กาสะลอง (common typo of กาซะลอง)
	    from -common to -spell.

2025-07-03  Theppitak Karoonboonyanan <theppitak@gmail.com>

	Update tdict-std as found

	* data/tdict-std.txt:
	* data/tdict-common.txt:
	* data/tdict-spell.txt:
	  - กาฬาวก -> กาฬาวกหัตถี
	  - add จิรัฐิติกาล
	  - remove ญานาซะฮ์, add more-common ญะนาซะห์ to -common
	  - ตัณฑุล -> ตัณฑุละ
	  - บังอวจ -> บังอวด, add บังอวจ to -spell
	  - ม่อลอกม่อแลก -> ม่อล่อกม่อแล่ก
	  - มะลอกมะแลก -> มะล่อกมะแล่ก
	  - add มัฆวา
	  - ลิกขา -> ลิกษา, add ลิกขา to -common
	  - remove เหมี่ยว
	* data/tdict-std-compound.txt:
	  - add เกมโชว์

2025-06-30  Marc Mutz <@marcmutz@github.com>

	Make static tables const

	* src/thbrk/brk-ctype.c (_char_class, _break_table):
	* src/thcoll/cweight.c (char_weight_tbl_):
	* src/thwchar/thwchar.c (tis620_0_uni_map_, uni_tis620_0_map_,
	  tis620_1_uni_map_, tis620_2_uni_map_):
	  - Declare static tables as const.

2025-06-30  Theppitak Karoonboonyanan <theppitak@gmail.com>

	Adjust code sequence a little bit.

	* src/thbrk/brk-maximal.c (brk_pool_node_new_from_free_list):
	  - I'd rather keep the old logic that the brk_shot_reuse()
	    is called upon 'node', which was picked beforehand.

2025-06-30  Marc Mutz <@marcmutz@github.com>

	brk_pool_node_new: realloc() in brk_shot_reuse() can fail

	* src/thbrk/brk-maximal.c:

	Handle failure of realloc() in brk_shot_reuse(), which requires adding
	a return value to brk_shot_reuse() and handling it in
	brk_pool_new_node().

	If brk_shot_reuse() fails, try allocating a new node. Yes, if
	realloc() failed, a following malloc() will likely fail, too, but this
	way the error at least propagates up the call chain.

	To keep the logic clean, factor the old if (env->free_list) code into
	a separate function brk_pool_node_new_from_free_list().

	Fixes #23.

2024-11-05  Theppitak Karoonboonyanan <theppitak@gmail.com>

	Remove standardized terms from tdict-science.

	* data/tdict-science.txt, data/tdict-spell.txt:
	  - Remove "กาแล็กโทส" and "แล็กโทส", which are already in tdict-std.
	  - Move spelling variations to tdict-spell.

2024-11-05  Theppitak Karoonboonyanan <theppitak@gmail.com>

	Add entries to std, std-compound.

	* data/tdict-std.txt, data/tdict-std-compound.txt:
	  - Add some new entries from the web.

2024-10-30  Arthit Suriyawongkul <arthit@gmail.com>

	Add data README explaining word lists.

	* +data/README:
	  Added to describe the purpose of each word list.

2024-08-22  Theppitak Karoonboonyanan <theppitak@gmail.com>

	Update std. spelling ทุกฏ -> ทุกกฏ in dictionary.

	According to RI dict 2542 -> 2554 update.

	* tdict-std.txt:
	  - Add new spelling 'ทุกกฏ'.
	* tdict-std.txt, tdict-spell.txt:
	  - Move old spelling 'ทุกฏ' to tdict-spell.

2024-08-22  Theppitak Karoonboonyanan <theppitak@gmail.com>

	Update word break dictionary.

	* data/tdict-common.txt:
	* data/tdict-proper.txt:
	* data/tdict-science.txt:
	* data/tdict-spell.txt:
	  - Add words.

	* data/tdict-common.txt:
	  - Correct collation order of 'บิสซิเนส'.

2023-12-06  Theppitak Karoonboonyanan <theppitak@gmail.com>

	Update word break dictionary.

	* data/tdict-common.txt:
	* data/tdict-currency.txt:
	* data/tdict-district.txt:
	* data/tdict-history.txt:
	* data/tdict-ict.txt:
	* data/tdict-lang-ethnic.txt:
	* data/tdict-proper.txt:
	* data/tdict-science.txt:
	* data/tdict-spell.txt:
	* data/tdict-std.txt:
	  - Add words.

2023-12-06  Montree Phromthong <montree.p@digitsoul.com>

	Add country "คอซอวอ".

	* data/tdict-country.txt:
	  - Add "คอซอวอ".

2023-12-06  Arthit Suriyawongkul <arthit@gmail.com>

	Update README.

	* README: Add note on first release date.

2022-11-18  Theppitak Karoonboonyanan <theppitak@gmail.com>

	Update word break dictionary.

	* data/tdict-std-compound.txt:
	  - Remove rare compound "สู่สม", which caused weird word segmentation
	    "สู่สม|ดุล".

2022-11-18  Theppitak Karoonboonyanan <theppitak@gmail.com>

	Update word break dictionary.

	* data/tdict-city.txt:
	* data/tdict-common.txt:
	* data/tdict-geo.txt:
	* data/tdict-history.txt:
	* data/tdict-ict.txt:
	* data/tdict-proper.txt:
	* data/tdict-science.txt:
	* data/tdict-slang.txt:
	  - Add words.

2022-06-25  Theppitak Karoonboonyanan  <theppitak@gmail.com>

	Update word break dictionary.

	* data/tdict-std.txt:
	  - Add some entries from on-line Royal Academy dictionary,
	    as found while working on thai-synonym.

2021-12-30  Theppitak Karoonboonyanan  <theppitak@gmail.com>

	Update word break dictionary.

	* data/tdict-std.txt:
	  - Update some entries from on-line Royal Academy dictionary,
	    as found while working on TeX hyphenation patterns.
```

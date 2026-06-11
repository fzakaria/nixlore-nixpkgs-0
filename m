From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-unwrapped: 0.12.2 -> 0.12.3
Date: Thu, 11 Jun 2026 11:29:11 +0000
Message-ID: <530655.c4680050420@nixpkgs.nixlore.dev>
In-Reply-To: <530655@nixpkgs.nixlore.dev>
References: <530655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530655#issuecomment-4680050420
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Didn't the orgmode plugin fail last time as well? Anyways, full log: https://fs.toostveen.nl/paste/cFwBirAfI.txt?k=-DW7f4k3
>
> Edit: passed it thru ansifilter

Based on the file path of the failing test, it looks like a UI change is causing the failure.

I suggest to add an override that patches the offending test cases in the `preCheck` for now.
```
========================================	
Testing: 	/build/source/tests/plenary/ui/mappings/archive_spec.lua	
Fail	||	Archive should refile headline to archive and create archive file	
            /build/source/tests/plenary/ui/mappings/archive_spec.lua:26: Expected objects to be the same.
            Passed in:
            (table: 0x7ffff5382610) {
              [1] = '* foobar'
              [2] = '  :PROPERTIES:'
              [3] = '  :ARCHIVE_TIME: 2026-06-11 Thu 09:26'
              [4] = '  :ARCHIVE_FILE: /build/nvim.nixbld/KHanYu/0.org'
              [5] = '  :ARCHIVE_CATEGORY: 0'
              [6] = '  :ARCHIVE_TODO: '
              [7] = '  :END:'
             *[8] = '' }
            Expected:
            (table: 0x7ffff5382440) {
              [1] = '* foobar'
              [2] = '  :PROPERTIES:'
              [3] = '  :ARCHIVE_TIME: 2026-06-11 Thu 09:26'
              [4] = '  :ARCHIVE_FILE: /build/nvim.nixbld/KHanYu/0.org'
              [5] = '  :ARCHIVE_CATEGORY: 0'
              [6] = '  :ARCHIVE_TODO: '
              [7] = '  :END:' }
            
            stack traceback:
            	/build/source/tests/plenary/ui/mappings/archive_spec.lua:26: in function </build/source/tests/plenary/ui/mappings/archive_spec.lua:5>
            	
Fail	||	Archive should set properties on top-level headline when refiling subtree	
            /build/source/tests/plenary/ui/mappings/archive_spec.lua:54: Expected objects to be the same.
            Passed in:
            (table: 0x7ffff52b9120) {
              [1] = '* foobar'
              [2] = '  :PROPERTIES:'
              [3] = '  :ARCHIVE_TIME: 2026-06-11 Thu 09:26'
              [4] = '  :ARCHIVE_FILE: /build/nvim.nixbld/KHanYu/1.org'
              [5] = '  :ARCHIVE_CATEGORY: 1'
              [6] = '  :ARCHIVE_TODO: '
              [7] = '  :END:'
              [8] = '** baz'
             *[9] = '' }
            Expected:
            (table: 0x7ffff52b8ef0) {
              [1] = '* foobar'
              [2] = '  :PROPERTIES:'
              [3] = '  :ARCHIVE_TIME: 2026-06-11 Thu 09:26'
              [4] = '  :ARCHIVE_FILE: /build/nvim.nixbld/KHanYu/1.org'
              [5] = '  :ARCHIVE_CATEGORY: 1'
              [6] = '  :ARCHIVE_TODO: '
              [7] = '  :END:'
              [8] = '** baz' }
            
            stack traceback:
            	/build/source/tests/plenary/ui/mappings/archive_spec.lua:54: in function </build/source/tests/plenary/ui/mappings/archive_spec.lua:38>
            	
Fail	||	Archive sets outline path when archiving lower-level headline	
            /build/source/tests/plenary/ui/mappings/archive_spec.lua:84: Expected objects to be the same.
            Passed in:
            (table: 0x7ffff758fcb0) {
              [1] = '* TODO baz'
              [2] = '  :PROPERTIES:'
              [3] = '  :ARCHIVE_TIME: 2026-06-11 Thu 09:26'
              [4] = '  :ARCHIVE_FILE: /build/nvim.nixbld/KHanYu/2.org'
              [5] = '  :ARCHIVE_OLPATH: foo/bar'
              [6] = '  :ARCHIVE_CATEGORY: 2'
              [7] = '  :ARCHIVE_TODO: TODO'
              [8] = '  :END:'
              [9] = '  Body text baz'
             *[10] = '' }
            Expected:
            (table: 0x7ffff758dbc0) {
              [1] = '* TODO baz'
              [2] = '  :PROPERTIES:'
              [3] = '  :ARCHIVE_TIME: 2026-06-11 Thu 09:26'
              [4] = '  :ARCHIVE_FILE: /build/nvim.nixbld/KHanYu/2.org'
              [5] = '  :ARCHIVE_OLPATH: foo/bar'
              [6] = '  :ARCHIVE_CATEGORY: 2'
              [7] = '  :ARCHIVE_TODO: TODO'
              [8] = '  :END:'
              [9] = '  Body text baz' }
            
            stack traceback:
            	/build/source/tests/plenary/ui/mappings/archive_spec.lua:84: in function </build/source/tests/plenary/ui/mappings/archive_spec.lua:67>
            	
Fail	||	Archive sets the correct archive category on the archived headline	
            /build/source/tests/plenary/ui/mappings/archive_spec.lua:115: Expected objects to be the same.
            Passed in:
            (table: 0x7ffff5238518) {
              [1] = '* foobar'
              [2] = '  :PROPERTIES:'
              [3] = '  :CATEGORY: custom_category'
              [4] = '  :ARCHIVE_TIME: 2026-06-11 Thu 09:26'
              [5] = '  :ARCHIVE_FILE: /build/nvim.nixbld/KHanYu/3.org'
              [6] = '  :ARCHIVE_CATEGORY: custom_category'
              [7] = '  :ARCHIVE_TODO: '
              [8] = '  :END:'
             *[9] = '' }
            Expected:
            (table: 0x7ffff5219c08) {
              [1] = '* foobar'
              [2] = '  :PROPERTIES:'
              [3] = '  :CATEGORY: custom_category'
              [4] = '  :ARCHIVE_TIME: 2026-06-11 Thu 09:26'
              [5] = '  :ARCHIVE_FILE: /build/nvim.nixbld/KHanYu/3.org'
              [6] = '  :ARCHIVE_CATEGORY: custom_category'
              [7] = '  :ARCHIVE_TODO: '
              [8] = '  :END:' }
            
            stack traceback:
            	/build/source/tests/plenary/ui/mappings/archive_spec.lua:115: in function </build/source/tests/plenary/ui/mappings/archive_spec.lua:97>
            	
	
Success: 	0	
Failed : 	4	
Errors : 	0	
========================================	
Tests Failed. Exit: 1	
```

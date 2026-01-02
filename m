From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 9.1.1918 -> 9.1.2035
Date: Fri, 02 Jan 2026 21:28:03 +0000
Message-ID: <476220.r3623916461@nixpkgs.nixlore.dev>
In-Reply-To: <476220@nixpkgs.nixlore.dev>
References: <476220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476220#pullrequestreview-3623916461
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I (@philiptaron) skimmed the commit messages then fed them into Opus 4.5, which had this summary.

This all looks sane, with a few standard C oopsies.

-----------


The update covers 117 patch versions (9.1.1918 to 9.1.2035) with 221 commits across 65 contributors. Here’s the summary:

## Summary of Vim Changes: 9.1.1918 → 9.1.2035

This update covers **117 patch versions** with approximately **221 commits**. Here are the key changes organized by category:

### 🔒 Security Fixes

- **9.1.1947**: Windows security fix - Vim could execute commands from the current directory
- **9.1.1948**: Windows fix - Vim was adding current directory to search path

### 🪟 Windows/GUI Improvements

- **9.1.2006**: ANSI colors correction in terminal
- **9.1.2005**: Added fullscreen support for Windows GUI version
- **9.1.2004**: Fixed `executable()` not finding files in directories with single character names
- **9.1.1966**: Dark mode in GUI is now supported on MS-Windows
- **9.1.1953**: Optimized `gui_mch_set_titlebar_colors()` which was being called excessively

### 🧠 Vim9 Script & Completion Improvements

- **9.1.1992**: Fixed heap buffer overflow with COMPAREANY instruction
- **9.1.1942**: Fixed assignment to read-only registers `@:` and `@%` now properly blocked
- **9.1.1933**: Added `complete_match()` function for better completion handling
- **9.1.1931**: Fixed wrong item selection with fuzzy completion and `noinsert`
- **9.1.1930**: Renamed `completefuzzycollect` option (was considered too obscure)
- **9.1.1929**: Fixed spell completion with fuzzy matching

### 📝 Editor Behavior Fixes

- **9.1.2022**: Fixed C++ keyword `class` used as member variable name
- **9.1.2001**: Fixed cursor ending up in wrong window after `:botright copen`
- **9.1.1999**: Clipboard provider now respects ‘clipboard’ option
- **9.1.1991**: Fixed `:setlocal` incorrectly changing global ‘omnifunc’
- **9.1.1965**: Fixed `q` accidentally starting recording at more prompt
- **9.1.1964**: Fixed wrong display when using `setline()` at hit-enter prompt
- **9.1.1963**: Added missing diff size limit for xdiff
- **9.1.1961**: Fixed `:0tab` behavior with `:stag` when ‘swb’ contains “newtab”
- **9.1.1960**: Fixed wrong position of info popup
- **9.1.1959**: Fixed wrong wrapping of long output using `:echowindow`
- **9.1.1958**: Fixed wrong display with `sign_unplace()` and `setline()` in CursorMoved
- **9.1.1955**: Fixed `sort()` not handling large numbers correctly
- **9.1.1954**: Fixed blob byte setting accepting values outside 0-255
- **9.1.1946**: Fixed inability to open help in the current window
- **9.1.1944**: `getwininfo()` now returns if statusline is visible
- **9.1.1943**: Fixed memory leak with `:breakadd expr`
- **9.1.1940**: Fixed clipboard registers `+` and `*` syncing without “autoselect”
- **9.1.1932**: Improved OSC terminal response detection

### 📁 Filetype Detection

- **9.1.2035**: New filetype detections added (version at target)
- **9.1.1962**: Erlang application resource files now recognized
- **9.1.1957**: bpftrace files now recognized
- **9.1.1936**: Erlang lexical files now recognized
- **9.1.1935**: Improved Erlang file recognition
- **9.1.1934**: Starlark files now properly recognized

### 📚 Runtime/Documentation Updates

- Updated Julia runtime files
- Updated Rust runtime to use `textwidth=100` for recommended style
- Updated Vim base syntax to match full `:help` and `:language` commands
- Updated lf syntax for version r39
- Updated i3config/swayconfig highlighting
- Updated Odin syntax for underscore-separated numeric literals
- Various documentation fixes and clarifications (typos, vim9.txt, eval.txt, builtin.txt, etc.)

### 🔧 Testing & CI

- Multiple test fixes for swapfile cleanup
- Fixed flaky tests (test_cmdline.vim, test_matchfuzzy, etc.)
- CI improvements including retiring socketserver runner
- Slow cursor positioning fixes for flaky test failures

### 🛠️ Other Improvements

- **9.1.1997**: Added out-of-memory check in vim9class.c
- **9.1.1928**: Simplified `xxd` exit_with_usage() function
- Various compiler warning fixes
- netrw fix for undefined variable `curwin` in `s:NetrwMenu()`

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>

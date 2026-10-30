From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 9.2.1164 -> 9.2.1252
Date: Fri, 30 Oct 2026 19:11:06 +0000
Message-ID: <580694.r5717457895@nixpkgs.nixlore.dev>
In-Reply-To: <580694@nixpkgs.nixlore.dev>
References: <580694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580694#pullrequestreview-5717457895
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built `vim` and `vim-full` on x86_64-linux and smoke-tested.

-----

LLM summation of the release notes.

----

It's a maintenance release made up of fixes, with a few small new features. Here are the parts that matter for nixpkgs users.

  Security fixes
  - 9.2.1177: opening Ruby files could inject code through rubycomplete, because it ran eval() on text from the buffer.
  - 9.2.1178: the R Markdown syntax file could inject code through the language name on fenced code blocks.
  - 9.2.1201: the cargo quickfix plugin could inject code because it ran cd as a command string. It now uses chdir().
  - Runtime plugins without a patch number: the c, go, sshconfig, systemd, gnat, cppcheck and gitrevlist scripts now escape their arguments properly before passing them to keywordprg or a shell. They are the same class of bug.

  On their own, these security fixes make the bump worth taking.

  Behavior changes
  - 9.2.1184: reverts the "dry run" feature added in 9.2.1084 and 9.2.1140, after negative feedback from users. Anyone who started relying on it in the last few weeks loses it.
  - 9.2.1239: adds a new pathopt value to 'completeopt', which makes file name completion search 'path'. It's off by default.
  - 9.2.1245: :tnoremap <C-x>-style mappings now fire when the terminal job uses the kitty keyboard protocol or modifyOtherKeys.

  Vim9 script (the largest group, about 40 patches)
  - Generics got stricter type checks:
    - type arguments on inherited methods and methods called through interfaces
    - nested generic functions
    - varargs
    - type variables used inside lambdas
  - Tuples got fixes and new tests:
    - a crash when concatenating tuples
    - types lost when indexing a tuple literal or in :for loops
    - :echomsg and :echoerr can now print tuples
  - Crashes, leaks and memory bugs fixed:
    - crashes in object method calls, in lambdas assigning to an outer argument, and with :silent!
    - a crash when a type is nested very deeply
    - a buffer overflow with long type arguments
    - several memory leaks

  General bugs
  - Regex fixes:
    - case-folded matches could end in the middle of a UTF-8 character
    - the NFA engine could miss case-folded characters with a different width
    - a redundant-work fix for the NFA engine
  - Use-after-free fixes:
    - garbage collection with a pending :defer
    - a crash with //e
    - an overflow when concatenating huge strings
  - Display and editing fixes:
    - 'smoothscroll' and gj/gk with virtual text
    - the '] mark after a forced motion
    - d<C-V> in a one-column block
    - fixed-size windows growing when another window closes

  Platform and GUI
  - GTK4: the tab page look is updated, toolbar icons are no longer duplicated, and menu accelerator text is dimmed properly.
  - GTK3: dialog buttons have keyboard shortcuts.
  - MS-Windows: a batch of speedups for executable(), filereadable() and file status checks. These don't affect our builds.
  - Sixel images: fixes for the image code (the GTK2 compile error, a memory leak).

  Runtime
  - netrw fixes for O on local listings.
  - ISPC filetype detection.
  - Updated colorschemes, TypeScript and Algol68 syntax.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>

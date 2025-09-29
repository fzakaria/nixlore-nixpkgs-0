From: "squarepear" <squarepear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdscript-formatter: init at 0.14.0
Date: Mon, 29 Sep 2025 15:02:06 +0000
Message-ID: <445935.c3347503480@nixpkgs.nixlore.dev>
In-Reply-To: <445935@nixpkgs.nixlore.dev>
References: <445935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445935#issuecomment-3347503480
X-GitHub-Login: squarepear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That does seem to fix it, but I feel like there has to be an better alternative? The `deepClone` option means that the entire git history is included in the source, not just the specific commit. That's not terrible though on such a small repo, so it may not be that big of an issue?

Now that the package is actually getting to and past the build step, there is a new issue. Some of the tests are not passing in the `checkPhase`:
```
gdscript-formatter> failures:
gdscript-formatter> 
gdscript-formatter> ---- comments_basic stdout ----
gdscript-formatter> 
gdscript-formatter> Formatted output doesn't match expected for /build/source/tests/input/comments_basic.gd
gdscript-formatter> Diff between expected(-) and formatted output(+):
gdscript-formatter>  #·first·line·comment↲
gdscript-formatter>  @tool↲
gdscript-formatter>  class_name·Aaa↲
gdscript-formatter>  extends·Node↲
gdscript-formatter>  ↲
gdscript-formatter> +↲
gdscript-formatter>  #·after·extends·comment↲
gdscript-formatter>  ↲
gdscript-formatter>  #·before·statement·comment↲
gdscript-formatter>  var·a·=·10·#·inline·comment↲
gdscript-formatter>  #·after·statement·comment↲
gdscript-formatter>  ↲
gdscript-formatter>  var·b·=·10↲
gdscript-formatter>  #·after·statement·comment↲
gdscript-formatter> 
gdscript-formatter> Raw strings:
gdscript-formatter> 
gdscript-formatter> EXPECTED (raw):
gdscript-formatter> "# first line comment\n@tool\nclass_name Aaa\nextends Node\n\n# after extends comment\n\n# before statement comment\nvar a = 10 # inline comment\n# after statement comment\n\nvar b = 10\n# after statement comment\n"
gdscript-formatter> 
gdscript-formatter> GOT (raw):
gdscript-formatter> "# first line comment\n@tool\nclass_name Aaa\nextends Node\n\n\n# after extends comment\n\n# before statement comment\nvar a = 10 # inline comment\n# after statement comment\n\nvar b = 10\n# after statement comment\n"
gdscript-formatter> 
gdscript-formatter> thread 'comments_basic' panicked at tests/integration_tests.rs:37:9:
gdscript-formatter> Assertion failed
gdscript-formatter> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
gdscript-formatter> 
gdscript-formatter> ---- reorder_class_docstring stdout ----
gdscript-formatter> 
gdscript-formatter> Formatted output doesn't match expected for /build/source/tests/reorder_code/input/reorder_class_docstring.gd
gdscript-formatter> Diff between expected(-) and formatted output(+):
gdscript-formatter>  class_name·TestClass↲
gdscript-formatter>  extends·Node↲
gdscript-formatter>  ##·This·is·the·class·docstring↲
gdscript-formatter>  ##·It·has·multiple·lines.↲
gdscript-formatter>  ↲
gdscript-formatter>  ↲
gdscript-formatter>  func·a():↲
gdscript-formatter>  ⇥   pass↲
gdscript-formatter>  ↲
gdscript-formatter>  ↲
gdscript-formatter>  func·b():↲
gdscript-formatter> -⇥   pass↲
gdscript-formatter> +⇥   pass↲
gdscript-formatter> 
gdscript-formatter> Raw strings:
gdscript-formatter> 
gdscript-formatter> EXPECTED (raw):
gdscript-formatter> "class_name TestClass\nextends Node\n## This is the class docstring\n## It has multiple lines.\n\n\nfunc a():\n\tpass\n\n\nfunc b():\n\tpass"
gdscript-formatter> 
gdscript-formatter> GOT (raw):
gdscript-formatter> "class_name TestClass\nextends Node\n## This is the class docstring\n## It has multiple lines.\n\n\nfunc a():\n\tpass\n\n\nfunc b():\n\tpass\n"
gdscript-formatter> 
gdscript-formatter> thread 'reorder_class_docstring' panicked at tests/integration_tests.rs:37:9:
gdscript-formatter> Assertion failed
gdscript-formatter> 
gdscript-formatter> ---- reorder_regions stdout ----
gdscript-formatter> 
gdscript-formatter> Formatted output doesn't match expected for /build/source/tests/reorder_code/input/reorder_regions.gd
gdscript-formatter> Diff between expected(-) and formatted output(+):
gdscript-formatter>  class_name·Test↲
gdscript-formatter>  extends·Node↲
gdscript-formatter>  ↲
gdscript-formatter> +↲
gdscript-formatter>  func·a():↲
gdscript-formatter>  ⇥   pass↲
gdscript-formatter>  ↲
gdscript-formatter>  ↲
gdscript-formatter>  #region·something↲
gdscript-formatter>  func·bar():↲
gdscript-formatter>  ⇥   pass↲
gdscript-formatter>  #endregion↲
gdscript-formatter>  ↲
gdscript-formatter>  ↲
gdscript-formatter>  func·c():↲
gdscript-formatter>  ⇥   pass↲
gdscript-formatter>  ↲
gdscript-formatter>  ↲
gdscript-formatter>  func·helper():↲
gdscript-formatter>  ⇥   pass↲
gdscript-formatter> 
gdscript-formatter> Raw strings:
gdscript-formatter> 
gdscript-formatter> EXPECTED (raw):
gdscript-formatter> "class_name Test\nextends Node\n\nfunc a():\n\tpass\n\n\n#region something\nfunc bar():\n\tpass\n#endregion\n\n\nfunc c():\n\tpass\n\n\nfunc helper():\n\tpass\n"
gdscript-formatter> 
gdscript-formatter> GOT (raw):
gdscript-formatter> "class_name Test\nextends Node\n\n\nfunc a():\n\tpass\n\n\n#region something\nfunc bar():\n\tpass\n#endregion\n\n\nfunc c():\n\tpass\n\n\nfunc helper():\n\tpass\n"
gdscript-formatter> 
gdscript-formatter> thread 'reorder_regions' panicked at tests/integration_tests.rs:37:9:
gdscript-formatter> Assertion failed
gdscript-formatter> 
gdscript-formatter> 
gdscript-formatter> failures:
gdscript-formatter>     comments_basic
gdscript-formatter>     reorder_class_docstring
gdscript-formatter>     reorder_regions
gdscript-formatter> 
gdscript-formatter> test result: FAILED. 52 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.16s
```

I'll check if the same issues happen building it in the repo.

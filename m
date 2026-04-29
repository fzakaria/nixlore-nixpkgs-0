From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.TextCSV_XS: 1.52 -> 1.62
Date: Wed, 29 Apr 2026 16:16:16 +0000
Message-ID: <514747.r4198767397@nixpkgs.nixlore.dev>
In-Reply-To: <514747@nixpkgs.nixlore.dev>
References: <514747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514747#pullrequestreview-4198767397
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No new failures, looks good.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514747`
Commit: `92f5a5ed9d6b0767541f005687e95a5ad0babb9d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pgbadger

  :white_check_mark: 34 packages built:

- biber
- biber-for-tectonic
- biber-for-tectonic.devdoc
- biber-ms
- biber-ms.devdoc
- biber.devdoc
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- hxtools
- parallel-full
- parallel-full.doc
- parallel-full.man
- perlPackages.DBDCSV (perl5Packages.DBDCSV)
- perlPackages.DBDCSV.devdoc (perl5Packages.DBDCSV.devdoc)
- perlPackages.SpreadsheetCSV (perl5Packages.SpreadsheetCSV)
- perlPackages.SpreadsheetCSV.devdoc (perl5Packages.SpreadsheetCSV.devdoc)
- perlPackages.TextCSV_XS (perl5Packages.TextCSV_XS)
- perlPackages.TextCSV_XS.devdoc (perl5Packages.TextCSV_XS.devdoc)
- tectonic
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveBookPub
- texliveBookPub.info
- texliveBookPub.man
- texliveFull
- texliveFull.info
- texliveFull.man
- yosys-bluespec

---

Error logs: `x86_64-linux`

pgbadger
<pre>patching ./tools/pgbadger_tools...
patching ./tools/updt_embedded_rsc.pl...
patching ./pgbadger...
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for pgBadger
Writing MYMETA.yml and MYMETA.json
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash
cp pgbadger blib/script/pgbadger
&quot;/nix/store/xc6nj52vhg4ndmyxw7c5q6iqm8jzrwdm-perl-5.42.0/bin/perl&quot; -MExtUtils::MY -e &#x27;MY-&gt;fixin(shift)&#x27; -- blib/script/pgbadger
echo &quot;=head1 SYNOPSIS&quot; &gt; doc/synopsis.pod
./pgbadger --help &gt;&gt; doc/synopsis.pod
Attempt to call undefined import method with arguments (&quot;tmpdir&quot;) via package &quot;File::Spec&quot; (Perhaps you forgot to load the package?) at ./pgbadger line 47.
Possible precedence problem between ! and string eq at ./pgbadger line 20202.
make: *** [Makefile:937: doc/synopsis.pod] Error 2
rm doc/synopsis.pod</pre>
```
1.62    - 2026-04-29, H.Merijn Brand
    * It is 2026
    * Fix possible stack corruption (thanks leont) (issue 65)
      Fixes CVE-2026-7111
1.61    - 2025-07-26, H.Merijn Brand
    * Add love letter to CSV from xan project with reference
    * Bugtracker to github (long overdue) (issue 63)
    * Update to Devel::PPPort-3.73
1.60    - 2025-01-29, H.Merijn Brand
    * Add SECURITY.md
    * CR/NL/CRNL inside quoted fields not affected by strict_eol
    * Fix incorrect error 2014 (issue 62)
1.59    - 2025-01-05, H.Merijn Brand
    * Fixed EOL test for Windows with crnl layer
    * It is 2025
1.58    - 2024-12-30, H.Merijn Brand
    * Add strict_eol (warnings default in csv ())
    * Add XS line number in errors
    * Add streaming support - not set in stone
1.57    - 2024-11-12, H.Merijn Brand
    * Keep runtime error from csv ()
    * add csv (on_error)
1.56    - 2024-08-09, H.Merijn Brand
    * Yet another strict/comment_str conflict (issue 57)
    * Strict affected by column_names
1.55    - 2024-06-18, H.Merijn Brand
    * More fixes for strict under bind_columns (issue 54)
    * Strict won't hide previous error (issue 56)
    * Update to Devel::PPPort-3.72
1.54    - 2024-04-18, H.Merijn Brand
    * Fix doc (Jean Forget, RT#150757)
    * It is 2024
    * Fix comment_str with strict
    * Doc fixup (RT#151546)
1.53    - 2023-11-22, H.Merijn Brand
    * Two casts for -Wformat (issue 50)
    * Add --skip-empty to csv2xlsx
    * Add --font and --font-size to csv2xlsx
    * Fix skip_empty_rows ("skip") and trailing newlines (Corey Hickey, PR#52)
    * Fix comment in last line (RT#150501)
```

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>

From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiftool: 13.52 -> 13.58
Date: Sat, 02 May 2026 21:59:08 +0000
Message-ID: <515897.c4364809053@nixpkgs.nixlore.dev>
In-Reply-To: <515897@nixpkgs.nixlore.dev>
References: <515897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515897#issuecomment-4364809053
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `aarch64-linux`

  :x: 3 packages failed to build:

- nuweb
- python314Packages.mat2
- python314Packages.mat2.dist

  :white_check_mark: 93 packages built:

- advi
- ansel
- apostrophe
- art
- avrdude
- avrdudess
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- cropgui
- digikam
- exiftool (perl5Packages.ImageExifTool, perlPackages.ImageExifTool)
- exiftool.devdoc (perl5Packages.ImageExifTool.devdoc, perlPackages.ImageExifTool.devdoc)
- f2
- fastcap
- fastcap.doc
- fgallery
- fzf-preview
- gcstar
- geeqie
- go-away
- gotenberg
- gotenberg.hyphen
- hugin
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- immich
- klipper-firmware
- klipper-flash
- manga-cli
- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- megapixels
- metadata-cleaner
- mmixware
- ne
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- opentx
- paperless-ngx
- paperless-ngx.dist
- pdfarranger
- pdfarranger.dist
- phockup
- photofield
- photoprism
- photoview
- pict-rs
- plakativ
- plakativ.dist
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- recoll (python313Packages.recoll)
- python314Packages.img2pdf
- python314Packages.img2pdf.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
- python314Packages.pyexiftool
- python314Packages.pyexiftool.dist
- python314Packages.recoll
- qmk
- qmk.dist
- rapid-photo-downloader
- rapid-photo-downloader.dist
- ravedude
- recoll-nox
- shutter
- styx
- styx.lib
- styx.themes
- superfile
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- timelapse-deflicker
- tinygo
- yosys-bluespec

---

Error logs: `aarch64-linux`

nuweb
<pre>      |             ^~~~~~~~~~
main.c:198:15: error: too many arguments to function &#x27;collect_numbers&#x27;; expected 0, have 1
  198 |               collect_numbers(aux_name);
      |               ^~~~~~~~~~~~~~~ ~~~~~~~~
global.h:126:13: note: declared here
  126 | extern void collect_numbers();
      |             ^~~~~~~~~~~~~~~
main.c:199:15: error: too many arguments to function &#x27;write_tex&#x27;; expected 0, have 2
  199 |               write_tex(source_name, tex_name);
      |               ^~~~~~~~~ ~~~~~~~~~~~
global.h:107:13: note: declared here
  107 | extern void write_tex();
      |             ^~~~~~~~~
main.c:203:13: error: too many arguments to function &#x27;write_files&#x27;; expected 0, have 1
  203 |             write_files(file_names);
      |             ^~~~~~~~~~~ ~~~~~~~~~~
global.h:112:13: note: declared here
  112 | extern void write_files();
      |             ^~~~~~~~~~~
make: *** [&lt;builtin&gt;: main.o] Error 1</pre>

python314Packages.mat2
<pre>
tests/test_climat2.py:22: AssertionError
_____________________________ TestHelp.test_no_arg _____________________________

self = &lt;tests.test_climat2.TestHelp testMethod=test_no_arg&gt;

    def test_no_arg(self):
        proc = subprocess.Popen(mat2_binary, stdout=subprocess.PIPE)
        stdout, _ = proc.communicate()
        self.assertIn(b&#x27;mat2 [-h] [-V]&#x27;, stdout)
        self.assertIn(b&#x27;[--unknown-members policy]&#x27;, stdout)
        self.assertIn(b&#x27;[--inplace]&#x27;, stdout)
&gt;       self.assertIn(b&#x27; [-v]&#x27;, stdout)
E       AssertionError: b&#x27; [-v]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unknown-members policy] [--inplace] [--no-sandbox]\n            [-L | -s]\n            [-v | -l | --check-dependencies | files ...]\n\nMetadata anonymisation toolkit 2\n\npositional arguments:\n  files                 the files to process\n\noptions:\n  -h, --help            show this help message and exit\n  -V, --verbose         show more verbose status information\n  --unknown-members policy\n                        how to handle unknown members of archive-style files\n                        (policy should be one of: abort, omit, keep) [Default:\n                        abort]\n  --inplace             clean in place, without backup\n  --no-sandbox          Disable bubblewrap&#x27;s sandboxing\n  -v, --version         show program&#x27;s version number and exit\n  -l, --list            list all supported fileformats\n  --check-dependencies  check if mat2 has all the dependencies it needs\n  -L, --lightweight     remove SOME metadata\n  -s, --show            list harmful metadata detectable by mat2 without\n                        removing them\n&quot;

tests/test_climat2.py:33: AssertionError
=========================== short test summary info ============================
FAILED tests/test_climat2.py::TestHelp::test_help - AssertionError: b&#x27; [-v] [-l]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unkno...
FAILED tests/test_climat2.py::TestHelp::test_no_arg - AssertionError: b&#x27; [-v]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unknown-me...
================== 2 failed, 122 passed in 177.75s (0:02:57) ===================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 11 packages failed to build:

- advi
- manga-cli
- metadata-cleaner
- plakativ
- plakativ.dist
- recoll (python313Packages.recoll)
- python314Packages.mat2
- python314Packages.mat2.dist
- python314Packages.recoll
- recoll-nox
- superfile

  :white_check_mark: 52 packages built:

- blahtexml
- blahtexml.doc
- cropgui
- exiftool (perl5Packages.ImageExifTool, perlPackages.ImageExifTool)
- exiftool.devdoc (perl5Packages.ImageExifTool.devdoc, perlPackages.ImageExifTool.devdoc)
- f2
- fzf-preview
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- mmixware
- ne
- nuweb
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pdfarranger
- pdfarranger.dist
- phockup
- photofield
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- python314Packages.img2pdf
- python314Packages.img2pdf.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
- python314Packages.pyexiftool
- python314Packages.pyexiftool.dist
- styx
- styx.lib
- styx.themes
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- timelapse-deflicker

---

Error logs: `x86_64-darwin`

recoll
<pre>C compiler for the host machine: clang (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/pc7g2z1vjmqg68ic2xq1jgd4ml255ci8-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libxml-2.0 found: YES 2.15.1
Run-time dependency libxslt found: YES 1.1.45
Run-time dependency zlib found: YES 1.3.2
Run-time dependency libmagic found: YES 5.45
Run-time dependency xapian-core found: YES 1.4.31
Run-time dependency threads found: YES
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency x11 found: NO (tried pkgconfig and framework)

meson.build:79:25: ERROR: Dependency &quot;x11&quot; not found, tried pkgconfig and framework

A full log can be found at /nix/build/nix-10692-639328459/recoll-1.43.9/build/meson-logs/meson-log.txt</pre>

python314Packages.mat2
<pre>
tests/test_climat2.py:22: AssertionError
_____________________________ TestHelp.test_no_arg _____________________________

self = &lt;tests.test_climat2.TestHelp testMethod=test_no_arg&gt;

    def test_no_arg(self):
        proc = subprocess.Popen(mat2_binary, stdout=subprocess.PIPE)
        stdout, _ = proc.communicate()
        self.assertIn(b&#x27;mat2 [-h] [-V]&#x27;, stdout)
        self.assertIn(b&#x27;[--unknown-members policy]&#x27;, stdout)
        self.assertIn(b&#x27;[--inplace]&#x27;, stdout)
&gt;       self.assertIn(b&#x27; [-v]&#x27;, stdout)
E       AssertionError: b&#x27; [-v]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unknown-members policy] [--inplace] [--no-sandbox]\n            [-L | -s]\n            [-v | -l | --check-dependencies | files ...]\n\nMetadata anonymisation toolkit 2\n\npositional arguments:\n  files                 the files to process\n\noptions:\n  -h, --help            show this help message and exit\n  -V, --verbose         show more verbose status information\n  --unknown-members policy\n                        how to handle unknown members of archive-style files\n                        (policy should be one of: abort, omit, keep) [Default:\n                        abort]\n  --inplace             clean in place, without backup\n  --no-sandbox          Disable bubblewrap&#x27;s sandboxing\n  -v, --version         show program&#x27;s version number and exit\n  -l, --list            list all supported fileformats\n  --check-dependencies  check if mat2 has all the dependencies it needs\n  -L, --lightweight     remove SOME metadata\n  -s, --show            list harmful metadata detectable by mat2 without\n                        removing them\n&quot;

tests/test_climat2.py:33: AssertionError
=========================== short test summary info ============================
FAILED tests/test_climat2.py::TestHelp::test_help - AssertionError: b&#x27; [-v] [-l]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unkno...
FAILED tests/test_climat2.py::TestHelp::test_no_arg - AssertionError: b&#x27; [-v]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unknown-me...
================== 2 failed, 122 passed in 172.36s (0:02:52) ===================</pre>

python314Packages.recoll
<pre>C compiler for the host machine: clang (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/pc7g2z1vjmqg68ic2xq1jgd4ml255ci8-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libxml-2.0 found: YES 2.15.1
Run-time dependency libxslt found: YES 1.1.45
Run-time dependency zlib found: YES 1.3.2
Run-time dependency libmagic found: YES 5.45
Run-time dependency xapian-core found: YES 1.4.31
Run-time dependency threads found: YES
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency x11 found: NO (tried pkgconfig and framework)

meson.build:79:25: ERROR: Dependency &quot;x11&quot; not found, tried pkgconfig and framework

A full log can be found at /nix/build/nix-10692-639328458/recoll-1.43.9/build/meson-logs/meson-log.txt</pre>

recoll-nox
<pre>[100/132] Compiling C++ object librecoll.39.dylib.p/utils_readfile.cpp.o
[101/132] Compiling C++ object librecoll.39.dylib.p/utils_smallut.cpp.o
[102/132] Compiling C++ object librecoll.39.dylib.p/utils_strmatcher.cpp.o
[103/132] Compiling C++ object librecoll.39.dylib.p/utils_transcode.cpp.o
[104/132] Compiling C++ object librecoll.39.dylib.p/utils_utf8iter.cpp.o
[105/132] Compiling C++ object librecoll.39.dylib.p/utils_wipedir.cpp.o
[106/132] Compiling C++ object librecoll.39.dylib.p/utils_x11mon.cpp.o
[107/132] Compiling C++ object librecoll.39.dylib.p/utils_zlibut.cpp.o
[108/132] Compiling C++ object librecoll.39.dylib.p/internfile_finderxattr.cpp.o
[109/132] Linking target librecoll.39.dylib
FAILED: [code=1] librecoll.39.dylib
clang++  -o librecoll.39.dylib librecoll.39.dylib.p/aspell_rclaspell.cpp.o librecoll.39.dylib.p/bincimapmime_convert.cc.o librecoll.39.dylib.p/bincimapmime_mime-parsefull.cc.o librecoll.39.dylib.p/bincimapmime_mime-parseonlyheader.cc.o librecoll.39.dylib.p/bincimapmime_mime-printbody.cc.o librecoll.39.dylib.p/bincimapmime_mime.cc.o librecoll.39.dylib.p/common_cjksplitter.cpp.o librecoll.39.dylib.p/common_cnsplitter.cpp.o librecoll.39.dylib.p/common_cstr.cpp.o librecoll.39.dylib.p/common_firstmatchline.cpp.o librecoll.39.dylib.p/common_kosplitter.cpp.o librecoll.39.dylib.p/common_rclconfig.cpp.o librecoll.39.dylib.p/common_rclinit.cpp.o librecoll.39.dylib.p/common_rclutil.cpp.o librecoll.39.dylib.p/common_syngroups.cpp.o librecoll.39.dylib.p/common_textsplit.cpp.o librecoll.39.dylib.p/common_unacpp.cpp.o librecoll.39.dylib.p/common_webstore.cpp.o librecoll.39.dylib.p/index_webqueuefetcher.cpp.o librecoll.39.dylib.p/index_checkretryfailed.cpp.o librecoll.39.dylib.p/index_exefetcher.cpp.o librecoll.39.dylib.p/index_fetcher.cpp.o librecoll.39.dylib.p/index_fsfetcher.cpp.o librecoll.39.dylib.p/index_idxdiags.cpp.o librecoll.39.dylib.p/index_idxstatus.cpp.o librecoll.39.dylib.p/index_mimetype.cpp.o librecoll.39.dylib.p/index_subtreelist.cpp.o librecoll.39.dylib.p/internfile_extrameta.cpp.o librecoll.39.dylib.p/internfile_htmlparse.cpp.o librecoll.39.dylib.p/internfile_internfile.cpp.o librecoll.39.dylib.p/internfile_mh_exec.cpp.o librecoll.39.dylib.p/internfile_mh_execm.cpp.o librecoll.39.dylib.p/internfile_mh_html.cpp.o librecoll.39.dylib.p/internfile_mh_mail.cpp.o librecoll.39.dylib.p/internfile_mh_mbox.cpp.o librecoll.39.dylib.p/internfile_mh_text.cpp.o librecoll.39.dylib.p/internfile_mh_xslt.cpp.o librecoll.39.dylib.p/internfile_mimehandler.cpp.o librecoll.39.dylib.p/internfile_myhtmlparse.cpp.o librecoll.39.dylib.p/internfile_txtdcode.cpp.o librecoll.39.dylib.p/internfile_uncomp.cpp.o librecoll.39.dylib.p/query_docseq.cpp.o librecoll.39.dylib.p/query_docseqdb.cpp.o librecoll.39.dylib.p/query_docseqhist.cpp.o librecoll.39.dylib.p/query_dynconf.cpp.o librecoll.39.dylib.p/query_filtseq.cpp.o librecoll.39.dylib.p/common_plaintorich.cpp.o librecoll.39.dylib.p/query_qresultstore.cpp.o librecoll.39.dylib.p/query_recollq.cpp.o librecoll.39.dylib.p/query_reslistpager.cpp.o librecoll.39.dylib.p/query_sortseq.cpp.o librecoll.39.dylib.p/query_wasaparse.cpp.o librecoll.39.dylib.p/query_wasaparseaux.cpp.o librecoll.39.dylib.p/rcldb_daterange.cpp.o librecoll.39.dylib.p/rcldb_expansiondbs.cpp.o librecoll.39.dylib.p/rcldb_rclabstract.cpp.o librecoll.39.dylib.p/rcldb_rclabsfromtext.cpp.o librecoll.39.dylib.p/rcldb_rcldb.cpp.o librecoll.39.dylib.p/rcldb_rclndb.cpp.o librecoll.39.dylib.p/rcldb_rcldoc.cpp.o librecoll.39.dylib.p/rcldb_rcldups.cpp.o librecoll.39.dylib.p/rcldb_rclquery.cpp.o librecoll.39.dylib.p/rcldb_rclterms.cpp.o librecoll.39.dylib.p/rcldb_rclvalues.cpp.o librecoll.39.dylib.p/rcldb_searchdata.cpp.o librecoll.39.dylib.p/rcldb_searchdatatox.cpp.o librecoll.39.dylib.p/rcldb_searchdataxml.cpp.o librecoll.39.dylib.p/rcldb_stemdb.cpp.o librecoll.39.dylib.p/rcldb_stoplist.cpp.o librecoll.39.dylib.p/rcldb_synfamily.cpp.o librecoll.39.dylib.p/unac_unac.cpp.o librecoll.39.dylib.p/utils_appformime.cpp.o librecoll.39.dylib.p/utils_base64.cpp.o librecoll.39.dylib.p/utils_boolexp.cpp.o librecoll.39.dylib.p/utils_cancelcheck.cpp.o librecoll.39.dylib.p/utils_chrono.cpp.o librecoll.39.dylib.p/utils_circache.cpp.o librecoll.39.dylib.p/utils_closefrom.cpp.o librecoll.39.dylib.p/utils_cmdtalk.cpp.o librecoll.39.dylib.p/utils_conftree.cpp.o librecoll.39.dylib.p/utils_copyfile.cpp.o librecoll.39.dylib.p/utils_cpuconf.cpp.o librecoll.39.dylib.p/utils_ecrontab.cpp.o librecoll.39.dylib.p/utils_execmd.cpp.o librecoll.39.dylib.p/utils_fileudi.cpp.o librecoll.39.dylib.p/utils_fstreewalk.cpp.o librecoll.39.dylib.p/utils_hldata.cpp.o librecoll.39.dylib.p/utils_idfile.cpp.o librecoll.39.dylib.p/utils_listmem.cpp.o librecoll.39.dylib.p/utils_log.cpp.o librecoll.39.dylib.p/utils_md5.cpp.o librecoll.39.dylib.p/utils_md5ut.cpp.o librecoll.39.dylib.p/utils_mimeparse.cpp.o librecoll.39.dylib.p/utils_miniz.cpp.o librecoll.39.dylib.p/utils_netcon.cpp.o librecoll.39.dylib.p/utils_pathut.cpp.o librecoll.39.dylib.p/utils_powerstatus.cpp.o librecoll.39.dylib.p/utils_pxattr.cpp.o librecoll.39.dylib.p/utils_rclionice.cpp.o librecoll.39.dylib.p/utils_readfile.cpp.o librecoll.39.dylib.p/utils_smallut.cpp.o librecoll.39.dylib.p/utils_strmatcher.cpp.o librecoll.39.dylib.p/utils_transcode.cpp.o librecoll.39.dylib.p/utils_utf8iter.cpp.o librecoll.39.dylib.p/utils_wipedir.cpp.o librecoll.39.dylib.p/utils_x11mon.cpp.o librecoll.39.dylib.p/utils_zlibut.cpp.o librecoll.39.dylib.p/internfile_finderxattr.cpp.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -shared -install_name @rpath/librecoll.39.dylib -compatibility_version 39 -current_version 39 /nix/store/w9srg9vl1hjh284lgfikb5vwzmncxq1a-xapian-1.4.31/lib/libxapian.dylib /nix/store/dl70zrv8dg0f0zak31p5nff2xk1rybjp-libxml2-2.15.1/lib/libxml2.dylib /nix/store/fs0ras9ydvn6llkyqq2p64awh5q432qr-libxslt-1.1.45/lib/libxslt.dylib /nix/store/j49cq6vbq8jqa2b1bph5g8dz6y3lpwld-zlib-1.3.2-static/lib/libz.a /nix/store/45fyqlx0hqvmkws6f9c6lqynh5h8ww5c-file-5.45/lib/libmagic.dylib -liconv -F/nix/store/mwxca44jqzkpw41r2kbl0j52v6llsp6i-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks -framework CoreServices
Undefined symbols for architecture x86_64:
  &quot;_IOPSCopyPowerSourcesInfo&quot;, referenced from:
      PowerStatus::get() in utils_powerstatus.cpp.o
  &quot;_IOPSGetProvidingPowerSourceType&quot;, referenced from:
      PowerStatus::get() in utils_powerstatus.cpp.o
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.</pre>

superfile
<pre>        tokenize_test.go:187:
            	Error Trace:	/nix/build/nix-10692-639328461/source/src/internal/ui/prompt/tokenize_test.go:187
            	Error:      	Not equal:
            	            	expected: &quot;abc\n&quot;
            	            	actual  : &quot;&quot;

            	            	Diff:
            	            	--- Expected
            	            	+++ Actual
            	            	@@ -1,2 +1 @@
            	            	-abc

            	Test:       	Test_resolveShellSubstitution/Command_with_internal_substitution
        tokenize_test.go:189:
            	Error Trace:	/nix/build/nix-10692-639328461/source/src/internal/ui/prompt/tokenize_test.go:189
            	Error:      	Should be true
            	Test:       	Test_resolveShellSubstitution/Command_with_internal_substitution
FAIL
FAIL	github.com/yorukot/superfile/src/internal/ui/prompt	3.017s
FAIL</pre>

---

### `aarch64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- advi
- manga-cli
- metadata-cleaner
- plakativ
- plakativ.dist
- recoll (python313Packages.recoll)
- python314Packages.mat2
- python314Packages.mat2.dist
- python314Packages.recoll
- recoll-nox

  :white_check_mark: 56 packages built:

- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- cropgui
- exiftool (perl5Packages.ImageExifTool, perlPackages.ImageExifTool)
- exiftool.devdoc (perl5Packages.ImageExifTool.devdoc, perlPackages.ImageExifTool.devdoc)
- f2
- fzf-preview
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- mmixware
- ne
- nuweb
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pdfarranger
- pdfarranger.dist
- phockup
- photofield
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- python314Packages.img2pdf
- python314Packages.img2pdf.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
- python314Packages.pyexiftool
- python314Packages.pyexiftool.dist
- styx
- styx.lib
- styx.themes
- superfile
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- timelapse-deflicker
- yosys-bluespec

---

Error logs: `aarch64-darwin`

recoll
<pre>C compiler for the host machine: clang (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: aarch64
Host machine cpu: aarch64
Found pkg-config: YES (/nix/store/7693fhfqg2hddwl3kbbpinrdqdp71nq2-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libxml-2.0 found: YES 2.15.1
Run-time dependency libxslt found: YES 1.1.45
Run-time dependency zlib found: YES 1.3.2
Run-time dependency libmagic found: YES 5.45
Run-time dependency xapian-core found: YES 1.4.31
Run-time dependency threads found: YES
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency x11 found: NO (tried pkgconfig and framework)

meson.build:79:25: ERROR: Dependency &quot;x11&quot; not found, tried pkgconfig and framework

A full log can be found at /nix/build/nix-13911-4023136278/recoll-1.43.9/build/meson-logs/meson-log.txt</pre>

python314Packages.mat2
<pre>
tests/test_climat2.py:22: AssertionError
_____________________________ TestHelp.test_no_arg _____________________________

self = &lt;tests.test_climat2.TestHelp testMethod=test_no_arg&gt;

    def test_no_arg(self):
        proc = subprocess.Popen(mat2_binary, stdout=subprocess.PIPE)
        stdout, _ = proc.communicate()
        self.assertIn(b&#x27;mat2 [-h] [-V]&#x27;, stdout)
        self.assertIn(b&#x27;[--unknown-members policy]&#x27;, stdout)
        self.assertIn(b&#x27;[--inplace]&#x27;, stdout)
&gt;       self.assertIn(b&#x27; [-v]&#x27;, stdout)
E       AssertionError: b&#x27; [-v]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unknown-members policy] [--inplace] [--no-sandbox]\n            [-L | -s]\n            [-v | -l | --check-dependencies | files ...]\n\nMetadata anonymisation toolkit 2\n\npositional arguments:\n  files                 the files to process\n\noptions:\n  -h, --help            show this help message and exit\n  -V, --verbose         show more verbose status information\n  --unknown-members policy\n                        how to handle unknown members of archive-style files\n                        (policy should be one of: abort, omit, keep) [Default:\n                        abort]\n  --inplace             clean in place, without backup\n  --no-sandbox          Disable bubblewrap&#x27;s sandboxing\n  -v, --version         show program&#x27;s version number and exit\n  -l, --list            list all supported fileformats\n  --check-dependencies  check if mat2 has all the dependencies it needs\n  -L, --lightweight     remove SOME metadata\n  -s, --show            list harmful metadata detectable by mat2 without\n                        removing them\n&quot;

tests/test_climat2.py:33: AssertionError
=========================== short test summary info ============================
FAILED tests/test_climat2.py::TestHelp::test_help - AssertionError: b&#x27; [-v] [-l]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unkno...
FAILED tests/test_climat2.py::TestHelp::test_no_arg - AssertionError: b&#x27; [-v]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unknown-me...
================== 2 failed, 122 passed in 136.13s (0:02:16) ===================</pre>

python314Packages.recoll
<pre>C compiler for the host machine: clang (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: aarch64
Host machine cpu: aarch64
Found pkg-config: YES (/nix/store/7693fhfqg2hddwl3kbbpinrdqdp71nq2-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libxml-2.0 found: YES 2.15.1
Run-time dependency libxslt found: YES 1.1.45
Run-time dependency zlib found: YES 1.3.2
Run-time dependency libmagic found: YES 5.45
Run-time dependency xapian-core found: YES 1.4.31
Run-time dependency threads found: YES
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency x11 found: NO (tried pkgconfig and framework)

meson.build:79:25: ERROR: Dependency &quot;x11&quot; not found, tried pkgconfig and framework

A full log can be found at /nix/build/nix-13911-4023136279/recoll-1.43.9/build/meson-logs/meson-log.txt</pre>

recoll-nox
<pre>[100/132] Compiling C++ object librecoll.39.dylib.p/utils_readfile.cpp.o
[101/132] Compiling C++ object librecoll.39.dylib.p/utils_smallut.cpp.o
[102/132] Compiling C++ object librecoll.39.dylib.p/utils_strmatcher.cpp.o
[103/132] Compiling C++ object librecoll.39.dylib.p/utils_transcode.cpp.o
[104/132] Compiling C++ object librecoll.39.dylib.p/utils_utf8iter.cpp.o
[105/132] Compiling C++ object librecoll.39.dylib.p/utils_wipedir.cpp.o
[106/132] Compiling C++ object librecoll.39.dylib.p/utils_x11mon.cpp.o
[107/132] Compiling C++ object librecoll.39.dylib.p/utils_zlibut.cpp.o
[108/132] Compiling C++ object librecoll.39.dylib.p/internfile_finderxattr.cpp.o
[109/132] Linking target librecoll.39.dylib
FAILED: [code=1] librecoll.39.dylib
clang++  -o librecoll.39.dylib librecoll.39.dylib.p/aspell_rclaspell.cpp.o librecoll.39.dylib.p/bincimapmime_convert.cc.o librecoll.39.dylib.p/bincimapmime_mime-parsefull.cc.o librecoll.39.dylib.p/bincimapmime_mime-parseonlyheader.cc.o librecoll.39.dylib.p/bincimapmime_mime-printbody.cc.o librecoll.39.dylib.p/bincimapmime_mime.cc.o librecoll.39.dylib.p/common_cjksplitter.cpp.o librecoll.39.dylib.p/common_cnsplitter.cpp.o librecoll.39.dylib.p/common_cstr.cpp.o librecoll.39.dylib.p/common_firstmatchline.cpp.o librecoll.39.dylib.p/common_kosplitter.cpp.o librecoll.39.dylib.p/common_rclconfig.cpp.o librecoll.39.dylib.p/common_rclinit.cpp.o librecoll.39.dylib.p/common_rclutil.cpp.o librecoll.39.dylib.p/common_syngroups.cpp.o librecoll.39.dylib.p/common_textsplit.cpp.o librecoll.39.dylib.p/common_unacpp.cpp.o librecoll.39.dylib.p/common_webstore.cpp.o librecoll.39.dylib.p/index_webqueuefetcher.cpp.o librecoll.39.dylib.p/index_checkretryfailed.cpp.o librecoll.39.dylib.p/index_exefetcher.cpp.o librecoll.39.dylib.p/index_fetcher.cpp.o librecoll.39.dylib.p/index_fsfetcher.cpp.o librecoll.39.dylib.p/index_idxdiags.cpp.o librecoll.39.dylib.p/index_idxstatus.cpp.o librecoll.39.dylib.p/index_mimetype.cpp.o librecoll.39.dylib.p/index_subtreelist.cpp.o librecoll.39.dylib.p/internfile_extrameta.cpp.o librecoll.39.dylib.p/internfile_htmlparse.cpp.o librecoll.39.dylib.p/internfile_internfile.cpp.o librecoll.39.dylib.p/internfile_mh_exec.cpp.o librecoll.39.dylib.p/internfile_mh_execm.cpp.o librecoll.39.dylib.p/internfile_mh_html.cpp.o librecoll.39.dylib.p/internfile_mh_mail.cpp.o librecoll.39.dylib.p/internfile_mh_mbox.cpp.o librecoll.39.dylib.p/internfile_mh_text.cpp.o librecoll.39.dylib.p/internfile_mh_xslt.cpp.o librecoll.39.dylib.p/internfile_mimehandler.cpp.o librecoll.39.dylib.p/internfile_myhtmlparse.cpp.o librecoll.39.dylib.p/internfile_txtdcode.cpp.o librecoll.39.dylib.p/internfile_uncomp.cpp.o librecoll.39.dylib.p/query_docseq.cpp.o librecoll.39.dylib.p/query_docseqdb.cpp.o librecoll.39.dylib.p/query_docseqhist.cpp.o librecoll.39.dylib.p/query_dynconf.cpp.o librecoll.39.dylib.p/query_filtseq.cpp.o librecoll.39.dylib.p/common_plaintorich.cpp.o librecoll.39.dylib.p/query_qresultstore.cpp.o librecoll.39.dylib.p/query_recollq.cpp.o librecoll.39.dylib.p/query_reslistpager.cpp.o librecoll.39.dylib.p/query_sortseq.cpp.o librecoll.39.dylib.p/query_wasaparse.cpp.o librecoll.39.dylib.p/query_wasaparseaux.cpp.o librecoll.39.dylib.p/rcldb_daterange.cpp.o librecoll.39.dylib.p/rcldb_expansiondbs.cpp.o librecoll.39.dylib.p/rcldb_rclabstract.cpp.o librecoll.39.dylib.p/rcldb_rclabsfromtext.cpp.o librecoll.39.dylib.p/rcldb_rcldb.cpp.o librecoll.39.dylib.p/rcldb_rclndb.cpp.o librecoll.39.dylib.p/rcldb_rcldoc.cpp.o librecoll.39.dylib.p/rcldb_rcldups.cpp.o librecoll.39.dylib.p/rcldb_rclquery.cpp.o librecoll.39.dylib.p/rcldb_rclterms.cpp.o librecoll.39.dylib.p/rcldb_rclvalues.cpp.o librecoll.39.dylib.p/rcldb_searchdata.cpp.o librecoll.39.dylib.p/rcldb_searchdatatox.cpp.o librecoll.39.dylib.p/rcldb_searchdataxml.cpp.o librecoll.39.dylib.p/rcldb_stemdb.cpp.o librecoll.39.dylib.p/rcldb_stoplist.cpp.o librecoll.39.dylib.p/rcldb_synfamily.cpp.o librecoll.39.dylib.p/unac_unac.cpp.o librecoll.39.dylib.p/utils_appformime.cpp.o librecoll.39.dylib.p/utils_base64.cpp.o librecoll.39.dylib.p/utils_boolexp.cpp.o librecoll.39.dylib.p/utils_cancelcheck.cpp.o librecoll.39.dylib.p/utils_chrono.cpp.o librecoll.39.dylib.p/utils_circache.cpp.o librecoll.39.dylib.p/utils_closefrom.cpp.o librecoll.39.dylib.p/utils_cmdtalk.cpp.o librecoll.39.dylib.p/utils_conftree.cpp.o librecoll.39.dylib.p/utils_copyfile.cpp.o librecoll.39.dylib.p/utils_cpuconf.cpp.o librecoll.39.dylib.p/utils_ecrontab.cpp.o librecoll.39.dylib.p/utils_execmd.cpp.o librecoll.39.dylib.p/utils_fileudi.cpp.o librecoll.39.dylib.p/utils_fstreewalk.cpp.o librecoll.39.dylib.p/utils_hldata.cpp.o librecoll.39.dylib.p/utils_idfile.cpp.o librecoll.39.dylib.p/utils_listmem.cpp.o librecoll.39.dylib.p/utils_log.cpp.o librecoll.39.dylib.p/utils_md5.cpp.o librecoll.39.dylib.p/utils_md5ut.cpp.o librecoll.39.dylib.p/utils_mimeparse.cpp.o librecoll.39.dylib.p/utils_miniz.cpp.o librecoll.39.dylib.p/utils_netcon.cpp.o librecoll.39.dylib.p/utils_pathut.cpp.o librecoll.39.dylib.p/utils_powerstatus.cpp.o librecoll.39.dylib.p/utils_pxattr.cpp.o librecoll.39.dylib.p/utils_rclionice.cpp.o librecoll.39.dylib.p/utils_readfile.cpp.o librecoll.39.dylib.p/utils_smallut.cpp.o librecoll.39.dylib.p/utils_strmatcher.cpp.o librecoll.39.dylib.p/utils_transcode.cpp.o librecoll.39.dylib.p/utils_utf8iter.cpp.o librecoll.39.dylib.p/utils_wipedir.cpp.o librecoll.39.dylib.p/utils_x11mon.cpp.o librecoll.39.dylib.p/utils_zlibut.cpp.o librecoll.39.dylib.p/internfile_finderxattr.cpp.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -shared -install_name @rpath/librecoll.39.dylib -compatibility_version 39 -current_version 39 /nix/store/wmshrk9ni369j8h7dd9hmmmsxjy3yxrg-xapian-1.4.31/lib/libxapian.dylib /nix/store/1ij1f33zqwsbhrkpag7d0yz04p64m2fl-libxml2-2.15.1/lib/libxml2.dylib /nix/store/28aw5q2ih6jzr271qbhci4wb2y1h9194-libxslt-1.1.45/lib/libxslt.dylib /nix/store/0q24810a42m8kn1n01i49w451g4rxzjb-zlib-1.3.2-static/lib/libz.a /nix/store/wnbngm46r31nfwihyvi0q2qp5pz0saya-file-5.45/lib/libmagic.dylib -liconv -F/nix/store/rcqgjj8hphkhqark1ibiwfaa7yrzniz3-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks -framework CoreServices
Undefined symbols for architecture arm64:
  &quot;_IOPSCopyPowerSourcesInfo&quot;, referenced from:
      PowerStatus::get() in utils_powerstatus.cpp.o
  &quot;_IOPSGetProvidingPowerSourceType&quot;, referenced from:
      PowerStatus::get() in utils_powerstatus.cpp.o
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.</pre>

From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfium-binaries: 7643 -> 7734
Date: Thu, 19 Feb 2026 03:42:38 +0000
Message-ID: <484572.c3924520630@nixpkgs.nixlore.dev>
In-Reply-To: <484572@nixpkgs.nixlore.dev>
References: <484572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484572#issuecomment-3924520630
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484572`
Commit: `8d1f7ecaeece6c93900fda2236e22ea7e4bde165`

---
### `x86_64-linux`

  :x: 38 packages failed to build:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- docuseal
- open-webui
- open-webui.dist
- pdfding
- pdfding.dist
- python313Packages.camelot
- python313Packages.camelot.dist
- python313Packages.fpdf2
- python313Packages.fpdf2.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pypdfium2
- python313Packages.pypdfium2.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- python314Packages.camelot
- python314Packages.camelot.dist
- python314Packages.fpdf2
- python314Packages.fpdf2.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.pypdfium2
- python314Packages.pypdfium2.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.zebrafy
- python314Packages.zebrafy.dist
- tocpdf
- tocpdf.dist
- unstructured-api

  :white_check_mark: 11 packages built:

- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- butterfly
- butterfly.debug
- butterfly.pubcache
- pdfium-binaries
- pdfium-binaries-v8
- saber
- saber.debug
- saber.pubcache

---
### `aarch64-linux`

  :x: 33 packages failed to build:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- docuseal
- open-webui
- open-webui.dist
- pdfding
- pdfding.dist
- python313Packages.camelot
- python313Packages.camelot.dist
- python313Packages.fpdf2
- python313Packages.fpdf2.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pypdfium2
- python313Packages.pypdfium2.dist
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- python314Packages.camelot
- python314Packages.camelot.dist
- python314Packages.fpdf2
- python314Packages.fpdf2.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.pypdfium2
- python314Packages.pypdfium2.dist
- python314Packages.zebrafy
- python314Packages.zebrafy.dist
- tocpdf
- tocpdf.dist

  :white_check_mark: 11 packages built:

- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- butterfly
- butterfly.debug
- butterfly.pubcache
- pdfium-binaries
- pdfium-binaries-v8
- saber
- saber.debug
- saber.pubcache

---
### `aarch64-darwin`

  :x: 33 packages failed to build:

- pdfding
- pdfding.dist
- python313Packages.camelot
- python313Packages.camelot.dist
- python313Packages.fpdf2
- python313Packages.fpdf2.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pypdfium2
- python313Packages.pypdfium2.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- python314Packages.camelot
- python314Packages.camelot.dist
- python314Packages.fpdf2
- python314Packages.fpdf2.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.pypdfium2
- python314Packages.pypdfium2.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.zebrafy
- python314Packages.zebrafy.dist
- tocpdf
- tocpdf.dist
- unstructured-api

  :white_check_mark: 2 packages built:

- pdfium-binaries
- pdfium-binaries-v8

---

Error logs: `x86_64-linux`

python313Packages.pypdfium2
<pre>
    def test_get_text_bounded_defaults_with_rotation():

        # Regression test for BUG(149):
        # Make sure defaults use native PDF coordinates instead of normalized page size

        pdf = pdfium.PdfDocument(TestFiles.text)
        page = pdf[0]
        page.set_rotation(90)
        textpage = page.get_textpage()

        text = textpage.get_text_bounded()
&gt;       assert len(text) == 438
E       AssertionError: assert 447 == 438
E        +  where 447 = len(&#x27;quis nostrud exercitation ullamco laboris nisi ut aliquid ex ea\r\nUt enim ad minim veniam,\r\nsed eiusmod tempor inc...itat non proident, sunt in culpa qui\r\neu fugiat nulla pariatur.\r\n \r\nofficia deserunt mollit anim id est laborum.&#x27;)

tests/test_textpage.py:154: AssertionError
=========================== short test summary info ============================
FAILED tests/test_textpage.py::test_get_text_bounded_defaults_with_rotation - AssertionError: assert 447 == 438
======================== 1 failed, 164 passed in 0.46s =========================</pre>

python314Packages.pypdfium2
<pre>
    def test_get_text_bounded_defaults_with_rotation():

        # Regression test for BUG(149):
        # Make sure defaults use native PDF coordinates instead of normalized page size

        pdf = pdfium.PdfDocument(TestFiles.text)
        page = pdf[0]
        page.set_rotation(90)
        textpage = page.get_textpage()

        text = textpage.get_text_bounded()
&gt;       assert len(text) == 438
E       AssertionError: assert 447 == 438
E        +  where 447 = len(&#x27;quis nostrud exercitation ullamco laboris nisi ut aliquid ex ea\r\nUt enim ad minim veniam,\r\nsed eiusmod tempor inc...itat non proident, sunt in culpa qui\r\neu fugiat nulla pariatur.\r\n \r\nofficia deserunt mollit anim id est laborum.&#x27;)

tests/test_textpage.py:154: AssertionError
=========================== short test summary info ============================
FAILED tests/test_textpage.py::test_get_text_bounded_defaults_with_rotation - AssertionError: assert 447 == 438
======================== 1 failed, 164 passed in 0.52s =========================</pre>

---

Error logs: `aarch64-linux`

python313Packages.pypdfium2
<pre>
    def test_get_text_bounded_defaults_with_rotation():

        # Regression test for BUG(149):
        # Make sure defaults use native PDF coordinates instead of normalized page size

        pdf = pdfium.PdfDocument(TestFiles.text)
        page = pdf[0]
        page.set_rotation(90)
        textpage = page.get_textpage()

        text = textpage.get_text_bounded()
&gt;       assert len(text) == 438
E       AssertionError: assert 447 == 438
E        +  where 447 = len(&#x27;quis nostrud exercitation ullamco laboris nisi ut aliquid ex ea\r\nUt enim ad minim veniam,\r\nsed eiusmod tempor inc...itat non proident, sunt in culpa qui\r\neu fugiat nulla pariatur.\r\n \r\nofficia deserunt mollit anim id est laborum.&#x27;)

tests/test_textpage.py:154: AssertionError
=========================== short test summary info ============================
FAILED tests/test_textpage.py::test_get_text_bounded_defaults_with_rotation - AssertionError: assert 447 == 438
======================== 1 failed, 164 passed in 1.11s =========================</pre>

python314Packages.pypdfium2
<pre>
    def test_get_text_bounded_defaults_with_rotation():

        # Regression test for BUG(149):
        # Make sure defaults use native PDF coordinates instead of normalized page size

        pdf = pdfium.PdfDocument(TestFiles.text)
        page = pdf[0]
        page.set_rotation(90)
        textpage = page.get_textpage()

        text = textpage.get_text_bounded()
&gt;       assert len(text) == 438
E       AssertionError: assert 447 == 438
E        +  where 447 = len(&#x27;quis nostrud exercitation ullamco laboris nisi ut aliquid ex ea\r\nUt enim ad minim veniam,\r\nsed eiusmod tempor inc...itat non proident, sunt in culpa qui\r\neu fugiat nulla pariatur.\r\n \r\nofficia deserunt mollit anim id est laborum.&#x27;)

tests/test_textpage.py:154: AssertionError
=========================== short test summary info ============================
FAILED tests/test_textpage.py::test_get_text_bounded_defaults_with_rotation - AssertionError: assert 447 == 438
======================== 1 failed, 164 passed in 1.19s =========================</pre>

---

Error logs: `aarch64-darwin`

python313Packages.pypdfium2
<pre>copying src/pypdfium2/_cli/pdfinfo.py -&gt; build/lib/pypdfium2/_cli
copying src/pypdfium2/_cli/imgtopdf.py -&gt; build/lib/pypdfium2/_cli
creating build/lib/pypdfium2_raw
copying src/pypdfium2_raw/__init__.py -&gt; build/lib/pypdfium2_raw
copying src/pypdfium2_raw/bindings.py -&gt; build/lib/pypdfium2_raw
copying src/pypdfium2/version.json -&gt; build/lib/pypdfium2
copying src/pypdfium2_raw/version.json -&gt; build/lib/pypdfium2_raw
copying src/pypdfium2_raw/bindings.py -&gt; build/lib/pypdfium2_raw
installing to build/bdist.macosx-14.0-arm64/wheel
running install
running install_lib
creating build/bdist.macosx-14.0-arm64/wheel
creating build/bdist.macosx-14.0-arm64/wheel/pypdfium2_raw
copying build/lib/pypdfium2_raw/version.json -&gt; build/bdist.macosx-14.0-arm64/wheel/./pypdfium2_raw
copying build/lib/pypdfium2_raw/__init__.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./pypdfium2_raw
copying build/lib/pypdfium2_raw/bindings.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./pypdfium2_raw
creating build/bdist.macosx-14.0-arm64/wheel/pypdfium2
creating build/bdist.macosx-14.0-arm64/wheel/pypdfium2/_helpers
copying build/lib/pypdfium2/_helpers/matrix.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./pypdfium2/_helpers
copying build/lib</pre>

python314Packages.pypdfium2
<pre>creating build/lib/pypdfium2/_helpers
copying src/pypdfium2/_helpers/matrix.py -&gt; build/lib/pypdfium2/_helpers
copying src/pypdfium2/_helpers/misc.py -&gt; build/lib/pypdfium2/_helpers
copying src/pypdfium2/_helpers/pageobjects.py -&gt; build/lib/pypdfium2/_helpers
copying src/pypdfium2/_helpers/unsupported.py -&gt; build/lib/pypdfium2/_helpers
copying src/pypdfium2/_helpers/__init__.py -&gt; build/lib/pypdfium2/_helpers
copying src/pypdfium2/_helpers/page.py -&gt; build/lib/pypdfium2/_helpers
copying src/pypdfium2/_helpers/attachment.py -&gt; build/lib/pypdfium2/_helpers
copying src/pypdfium2/_helpers/textpage.py -&gt; build/lib/pypdfium2/_helpers
copying src/pypdfium2/_helpers/document.py -&gt; build/lib/pypdfium2/_helpers
copying src/pypdfium2/_helpers/bitmap.py -&gt; build/lib/pypdfium2/_helpers
creating build/lib/pypdfium2/internal
copying src/pypdfium2/internal/__init__.py -&gt; build/lib/pypdfium2/internal
copying src/pypdfium2/internal/consts.py -&gt; build/lib/pypdfium2/internal
copying src/pypdfium2/internal/utils.py -&gt; build/lib/pypdfium2/internal
copying src/pypdfium2/internal/bases.py -&gt; build/lib/pypdfium2/internal
creating build/lib/pypdfium2/_cli
copying src/pypdfium2/_cli/tile.py -&gt; build/lib/pypdfium2/_cli
copying src/pypdfium2/_cli/toc.py -&gt; build/lib/pypdfium2/_cli
copying </pre>

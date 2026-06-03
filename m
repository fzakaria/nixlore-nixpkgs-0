From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Wed, 03 Jun 2026 00:44:04 +0000
Message-ID: <513864.c4608130713@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-4608130713
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513864 --additional-package pdfium.passthru.tests --additional-package python314Packages.pypdfium2.passthru.tests --additional-package docusign.passthru.tests --skip-package libreoffice`
Commit: `e03388d4db4238f55574a6d7617ac98b07bd7e2e`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- docusign.passthru.tests

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- python314Packages.opensfm

  :white_check_mark: 45 packages built:

- alpaca
- bluebubbles
- butterfly
- convertx
- crewai (python313Packages.crewai)
- docuseal
- markitdown-mcp
- megacmd
- nixpkgs-manual
- ocrmypdf (python313Packages.ocrmypdf)
- open-webui
- paperless-ngx
- pdfding
- pdfium
- pdfium-full
- pdfium-v8
- pdfium.passthru.tests.clang
- python313Packages.camelot
- python313Packages.fpdf2
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.ocrmypdf_16
- python313Packages.opensfm
- python313Packages.pdfplumber
- python313Packages.pypdfium2
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-inference
- python314Packages.camelot
- python314Packages.crewai
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf_16
- python314Packages.pdfplumber
- python314Packages.pypdfium2
- python314Packages.pypdfium2.passthru.tests.cross
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-inference
- saber
- scantpaper
- tocpdf
- unstructured-api

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- docusign.passthru.tests

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- python314Packages.opensfm

  :white_check_mark: 41 packages built:

- alpaca
- bluebubbles
- butterfly
- convertx
- crewai (python313Packages.crewai)
- docuseal
- markitdown-mcp
- megacmd
- nixpkgs-manual
- ocrmypdf (python313Packages.ocrmypdf)
- open-webui
- paperless-ngx
- pdfding
- pdfium
- pdfium-full
- pdfium-v8
- pdfium.passthru.tests.clang
- python313Packages.camelot
- python313Packages.fpdf2
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.ocrmypdf_16
- python313Packages.opensfm
- python313Packages.pdfplumber
- python313Packages.pypdfium2 (python314Packages.pypdfium2.passthru.tests.cross)
- python313Packages.unstructured
- python313Packages.unstructured-client
- python314Packages.camelot
- python314Packages.crewai
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf_16
- python314Packages.pdfplumber
- python314Packages.pypdfium2
- python314Packages.unstructured
- python314Packages.unstructured-client
- saber
- scantpaper
- tocpdf

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- docusign.passthru.tests
- python314Packages.pypdfium2.passthru.tests.cross

  :white_check_mark: 32 packages built:

- markitdown-mcp
- megacmd
- nixpkgs-manual
- ocrmypdf (python313Packages.ocrmypdf)
- paperless-ngx
- pdfding
- pdfium
- pdfium-full
- pdfium-v8
- python313Packages.camelot
- python313Packages.fpdf2
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.ocrmypdf_16
- python313Packages.pdfplumber
- python313Packages.pypdfium2
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-inference
- python314Packages.camelot
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf_16
- python314Packages.pdfplumber
- python314Packages.pypdfium2
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-inference
- tocpdf
- unstructured-api

---

python314Packages.opensfm
<pre>
    def test_shot_view_ref_count() -&gt; None:
        &quot;&quot;&quot;Test that accessing shots via shot views maintains the map alive.&quot;&quot;&quot;
        rec = types.Reconstruction()
        camera1 = pygeometry.Camera.create_spherical()
        camera1.id = &quot;camera1&quot;
        rec.add_camera(camera1)
        rec.create_shot(&quot;shot1&quot;, &quot;camera1&quot;, pygeometry.Pose())
        rec.create_shot(&quot;shot2&quot;, &quot;camera1&quot;, pygeometry.Pose())

        # The reconstruction has ref count = 2
        count = sys.getrefcount(rec)
&gt;       assert count == 2
E       assert 1 == 2

opensfm/test/test_types.py:293: AssertionError
=========================== short test summary info ============================
FAILED opensfm/test/test_commands.py::test_run_all - _pickle.UnpicklingError: global &#x27;numpy._core.numeric._frombuffer&#x27; is forbidden
FAILED opensfm/test/test_types.py::test_shot_view_ref_count - assert 1 == 2
================= 2 failed, 250 passed, 1 deselected in 31.14s =================</pre>

---

python314Packages.opensfm
<pre>
    def test_shot_view_ref_count() -&gt; None:
        &quot;&quot;&quot;Test that accessing shots via shot views maintains the map alive.&quot;&quot;&quot;
        rec = types.Reconstruction()
        camera1 = pygeometry.Camera.create_spherical()
        camera1.id = &quot;camera1&quot;
        rec.add_camera(camera1)
        rec.create_shot(&quot;shot1&quot;, &quot;camera1&quot;, pygeometry.Pose())
        rec.create_shot(&quot;shot2&quot;, &quot;camera1&quot;, pygeometry.Pose())

        # The reconstruction has ref count = 2
        count = sys.getrefcount(rec)
&gt;       assert count == 2
E       assert 1 == 2

opensfm/test/test_types.py:293: AssertionError
=========================== short test summary info ============================
FAILED opensfm/test/test_commands.py::test_run_all - _pickle.UnpicklingError: global &#x27;numpy._core.numeric._frombuffer&#x27; is forbidden
FAILED opensfm/test/test_types.py::test_shot_view_ref_count - assert 1 == 2
=========== 2 failed, 250 passed, 1 deselected in 226.57s (0:03:46) ============</pre>

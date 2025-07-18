From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.docling-parse
Date: Fri, 18 Jul 2025 16:05:57 +0000
Message-ID: <426428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426428
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Switch to branch `nixos-unstable-small`, and run:

```
nix build .#python3Packages.docling-parse
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.5, pytest-8.3.5, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 14 items                                                             

tests/test_parse.py F...                                                 [ 28%]
tests/test_parse_v1.py ....                                              [ 57%]
tests/test_parse_v2.py ......                                            [100%]

=================================== FAILURES ===================================
___________________ test_reference_documents_from_filenames ____________________

    def test_reference_documents_from_filenames():
    
        parser = DoclingPdfParser(loglevel="fatal")
    
        pdf_docs = sorted(glob.glob(REGRESSION_FOLDER))
    
        assert len(pdf_docs) > 0, "len(pdf_docs)==0 -> nothing to test"
    
        for pdf_doc_path in pdf_docs:
            print(f"parsing {pdf_doc_path}")
    
            pdf_doc: PdfDocument = parser.load(
                path_or_stream=pdf_doc_path,
                boundary_type=PdfPageBoundaryType.CROP_BOX,  # default: CROP_BOX
                lazy=False,
            )  # default: True
            assert pdf_doc is not None
    
            # PdfDocument.iterate_pages() will automatically populate pages as they are yielded.
            # No need to call PdfDocument.load_all_pages() before.
            for page_no, pred_page in pdf_doc.iterate_pages():
                # print(f" -> Page {page_no} has {len(pred_page.sanitized.cells)} cells.")
    
                rname = os.path.basename(pdf_doc_path)
                fname = os.path.join(
                    GROUNDTRUTH_FOLDER, rname + f".page_no_{page_no}.py.json"
                )
    
                if GENERATE or (not os.path.exists(fname)):
                    pred_page.save_as_json(fname)
    
                    for unit in [TextCellUnit.CHAR, TextCellUnit.WORD, TextCellUnit.LINE]:
                        lines = pred_page.export_to_textlines(
                            cell_unit=unit,
                            add_fontkey=True,
                            add_fontname=False,
                        )
                        _fname = fname + f".{unit}.txt"
                        with open(_fname, "w") as fw:
                            fw.write("\n".join(lines))
                else:
                    # print(f"loading from {fname}")
    
                    for unit in [TextCellUnit.CHAR, TextCellUnit.WORD, TextCellUnit.LINE]:
                        _lines = pred_page.export_to_textlines(
                            cell_unit=unit,
                            add_fontkey=True,
                            add_fontname=False,
                        )
    
                        _fname = fname + f".{unit}.txt"
                        with open(_fname, "r") as fr:
                            lines = fr.readlines()
    
                        olines = "".join(lines)
                        _olines = "\n".join(_lines)
    
>                       assert olines == _olines, "olines==_olines"
E                       AssertionError: olines==_olines
E                       assert '(559.67, 010...      /C0_0 は' == '(559.67, 010...FT_TO_RIGHT は'
E                         
E                         (pytest_assertion plugin: representation of details failed: /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/lib/python3.13/difflib.py:193: RecursionError: maximum recursion depth exceeded.
E                          Probably an object has a faulty __repr__.)

tests/test_parse.py:266: AssertionError
----------------------------- Captured stdout call -----------------------------
parsing tests/data/regression/cropbox_versus_mediabox_01.pdf
=========================== short test summary info ============================
FAILED tests/test_parse.py::test_reference_documents_from_filenames - AssertionError: olines==_olines
=================== 1 failed, 13 passed in 220.20s (0:03:40) ===================
```

### Additional context

This seems to be introduced by applying both #425736 and #424693:

* If Docling-parse stays at 4.0.5, upgrading docling-core to latest version 2.43.0 can pass all tests.
* If Docling-parse is bumped to 4.1.0, the last known working docling-core version is 2.38.1 (I manually bisected it).


I checked the version constraints of all docling related packages, seems downgrading docling-core to 2.38.1 still satisfy all conditions. Not sure if downgrading docling-core to mitigate the build issue follow the recommended practice in maintaining Nixpkgs. If so, I can do this with an upcoming PR.


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.05 (Warbler), 25.05.20250718.77b13cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/vqzkgbcl706x2ib311a95xvaynvklsyi-source`

### Notify maintainers

@drupol 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426428

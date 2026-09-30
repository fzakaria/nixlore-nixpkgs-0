From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.14-pypdf (on aarch64)
Date: Wed, 30 Sep 2026 19:18:53 +0000
Message-ID: <568764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568764
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build a nixos-unstable (aarch64) system with python3.14-pypdf

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347792237

### Relevant log output
```console
pytest flags: -m pytest -m not\ \(enable_socket\)
============================= test session starts ==============================
platform linux -- Python 3.14.7, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
testpaths: tests
plugins: timeout-2.4.0
collected 1769 items / 404 deselected / 1365 selected                          

tests/generic/test_appearance_stream.py ..................               [  1%]
tests/generic/test_base.py ......                                        [  1%]
tests/generic/test_color.py ......                                       [  2%]
tests/generic/test_data_structures.py ...............F............       [  4%]
tests/generic/test_files.py s.........................................   [  7%]
tests/generic/test_image_inline.py .........                             [  7%]
tests/generic/test_image_xobject.py .......................              [  9%]
tests/generic/test_link.py ....                                          [  9%]
tests/generic/test_utils.py ..                                           [ 10%]
tests/scripts/test_example_files.py .                                    [ 10%]
tests/scripts/test_make_release.py .....................                 [ 11%]
tests/test_actions.py .................                                  [ 12%]
tests/test_annotations.py ...................................            [ 15%]
tests/test_cmap.py ........................                              [ 17%]
tests/test_codecs.py ...............                                     [ 18%]
tests/test_configuration.py ............                                 [ 19%]
tests/test_constants.py ....                                             [ 19%]
tests/test_doc_common.py s..................xxx......................... [ 23%]
........................                                                 [ 24%]
tests/test_encryption.py ....................s.......................... [ 28%]
...............................                                          [ 30%]
tests/test_filters.py .................................s............F... [ 34%]
..                                                                       [ 34%]
tests/test_font.py ..................                                    [ 35%]
tests/test_generic.py .................................................. [ 39%]
..............................................................           [ 43%]
tests/test_images.py ...................................                 [ 46%]
tests/test_merger.py ...........                                         [ 47%]
tests/test_page.py ..................................................... [ 51%]
.........................................................                [ 55%]
tests/test_page_labels.py .............................................. [ 58%]
.                                                                        [ 58%]
tests/test_pagerange.py .......................................          [ 61%]
tests/test_papersizes.py ..................                              [ 62%]
tests/test_pdfa.py .                                                     [ 62%]
tests/test_protocols.py .                                                [ 63%]
tests/test_reader.py ................x.................................. [ 66%]
........................................................................ [ 72%]
..                                                                       [ 72%]
tests/test_text_extraction.py ...............................            [ 74%]
tests/test_utils.py .................................................... [ 78%]
............................................................             [ 82%]
tests/test_workflows.py ....................                             [ 84%]
tests/test_writer.py ................................................... [ 87%]
.............s.......................................................... [ 93%]
.........................................                                [ 96%]
tests/test_xmp.py ..................................................     [ 99%]
tests/text_extraction/test_text_extraction_cache.py ...                  [100%]

=================================== FAILURES ===================================
_______ test_dictionary_object__read_from_stream__missing_length__limit ________

    @pytest.mark.timeout(5)
    def test_dictionary_object__read_from_stream__missing_length__limit() -> None:
>       reader = PdfReader(BytesIO(_make_pdf__read_from_stream__limit()))
                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/generic/test_data_structures.py:460: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

    def _make_pdf__read_from_stream__limit() -> bytes:
        offsets = []
        pdf = bytearray(b"%PDF-1.4\n")
    
        def add_obj(n: int, body: bytes) -> None:
            offsets.append((n, len(pdf)))
            pdf.extend(f"{n} 0 obj\n".encode())
            pdf.extend(body)
            pdf.extend(b"\nendobj\n")
    
        add_obj(1, b"<< /Type /Catalog /Pages 2 0 R >>")
        add_obj(2, b"<< /Type /Pages /Kids [3 0 R] /Count 1 >>")
        add_obj(3, b"<< /Type /Page /Parent 2 0 R /MediaBox [0 0 10 10] /Contents 4 0 R /Resources << >> >>")
        offsets.append((4, len(pdf)))
        pdf.extend(b"4 0 obj\n")
        pdf.extend(b"<< >>\nstream\n")
>       pdf.extend(b"A" * 75_000_001)
E       Failed: Timeout (>5.0s) from pytest-timeout.

tests/generic/test_data_structures.py:447: Failed
________________ test_flatedecode__decode_png_prediction__speed ________________

    @pytest.mark.timeout(5)  # Has been 20 seconds before.
    def test_flatedecode__decode_png_prediction__speed():
        columns = 4096
        rows = 120000
        row_length = columns + 1  # +1 for PNG filter byte
    
        # Build raw PNG-predicted data: every row starts with filter byte 0 (PNG None)
>       raw = bytearray(rows * row_length)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       Failed: Timeout (>5.0s) from pytest-timeout.

tests/test_filters.py:1182: Failed
=========================== short test summary info ============================
FAILED tests/generic/test_data_structures.py::test_dictionary_object__read_from_stream__missing_length__limit - Failed: Timeout (>5.0s) from pytest-timeout.
FAILED tests/test_filters.py::test_flatedecode__decode_png_prediction__speed - Failed: Timeout (>5.0s) from pytest-timeout.
= 2 failed, 1354 passed, 5 skipped, 404 deselected, 4 xfailed in 103.72s (0:01:43) =
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.11 (Zokor), 26.11.20260928.7a0f122`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/0m7d5p4262m5bv2jynm6zpcfgkwca855-source`

### Notify maintainers

@javaes

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568764

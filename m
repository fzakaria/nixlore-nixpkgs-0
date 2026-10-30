From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.fpdf2
Date: Fri, 30 Oct 2026 23:23:06 +0000
Message-ID: <581179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581179
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

install paperless or scantpaper which depends on this package

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/351529344

### Relevant log output
```console
error: Cannot build '/nix/store/yrc30xh4q2g7qqb5kndkn7yq7zikxxys-python3.13-fpdf2-2.8.9.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/5s38vpx0s2mgca9d6sypb3k4ifxrxn8g-python3.13-fpdf2-2.8.9
         /nix/store/z91nbinwhi0094sgchif3cbly6a9l77l-python3.13-fpdf2-2.8.9-dist
       Last 25 log lines:
       >
       > test/image/test_vector_image.py::test_svg_image_with_custom_size_and_no_viewbox
       >   /build/source/test/image/test_vector_image.py:105: UserWarning: <svg> has no "viewBox", using its "width" & "height" as default "viewBox"
       >     img = pdf.image(SVG_SRCDIR / "simple_rect_no_viewbox.svg", x=50, y=50, w=30, h=60)
       >
       > test/image/test_vector_image.py::test_svg_image_style_inherited_from_fpdf
       >   /build/source/test/image/test_vector_image.py:139: UserWarning: <svg> has no "viewBox", using its "width" & "height" as default "viewBox"
       >     pdf.image(
       >
       > test/image/test_vector_image.py::test_svg_image_from_bytesio
       >   /build/source/test/image/test_vector_image.py:152: UserWarning: <svg> has no "viewBox", using its "width" & "height" as default "viewBox"
       >     pdf.image(
       >
       > test/image/test_vector_image.py::test_svg_image_from_bytes
       >   /build/source/test/image/test_vector_image.py:165: UserWarning: <svg> has no "viewBox", using its "width" & "height" as default "viewBox"
       >     pdf.image(
       >
       > test/text/test_multi_cell.py::test_multi_cell_j_paragraphs
       >   /build/source/fpdf/fpdf.py:261: UserWarning: Dimensions for page format A5 were fixed in release 2.8.5
       >     warnings.warn(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED test/image/test_full_page_image.py::test_image_with_explicit_dimensions - AssertionError: 6732d6d8b5c10606bbcda99fc822c94c != c7b6e70b4b6b72d1b464c65...
       > = 1 failed, 1780 passed, 2 skipped, 4 deselected, 1 xfailed, 9 warnings in 167.32s (0:02:47) =
```
long log
```console
=================================== FAILURES ===================================
_____________________ test_image_with_explicit_dimensions ______________________

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/test_image_with_explicit_dimen0')

    def test_image_with_explicit_dimensions(tmp_path):
        pdf = FPDF()
        pdf.set_margin(0)
        pdf.add_page()
        pdf.image(
            HERE / "png_images/6c853ed9dacd5716bc54eb59cec30889.png",
            w=pdf.epw,
            dims=(500, 500),
        )
>       assert_pdf_equal(pdf, HERE / "image_with_explicit_dimensions.pdf", tmp_path)

test/image/test_full_page_image.py:54: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

actual = <fpdf.fpdf.FPDF object at 0x7fff9d2f9e50>
expected = PosixPath('/build/source/test/image/image_with_explicit_dimensions.pdf')
tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/test_image_with_explicit_dimen0')
linearize = False, at_epoch = True, generate = False, ignore_id_changes = False
ignore_original_obj_ids = False, ignore_xref_offsets = False

    def assert_pdf_equal(
        actual,
        expected,
        tmp_path,
        linearize=False,
        at_epoch=True,
        generate=False,
        ignore_id_changes=False,
        ignore_original_obj_ids=False,
        ignore_xref_offsets=False,
    ):
        """
        This compare the output of a `FPDF` instance (or `Template` instance),
        with the provided PDF file.
    
        The `CreationDate` of the newly generated PDF is fixed, so that it never triggers
        a diff.
    
        If the `qpdf` command is available on the `$PATH`, it will be used to perform the
        comparison, as it greatly helps debugging diffs. Otherwise, a hash-based comparison
        logic is used as a fallback.
    
        Args:
            actual: instance of `FPDF` or `Template`. The `output` or `render` method
              will be called on it.
            expected: instance of `FPDF`, `bytearray` or file path to a PDF file
              matching the expected output
            tmp_path (Path): temporary directory provided by pytest individually to the
              caller test function
            generate (bool): only generate `pdf` output to `rel_expected_pdf_filepath`
              and return. Useful to create new tests.
        """
        if isinstance(actual, Template):
            actual.render()
            actual_pdf = actual.pdf
        else:
            actual_pdf = actual
        if at_epoch:
            actual_pdf.creation_date = EPOCH
        if generate:
            assert isinstance(expected, pathlib.Path), (
                "When passing `True` to `generate`"
                "a pathlib.Path must be provided as the `expected` parameter"
            )
            actual_pdf.output(expected.open("wb"), linearize=linearize)
            return
        # Force ignore_id_changes when Python is linked against zlib-ng,
        # as the compressed data is not 100% identical to standard zlib.
        # https://github.com/python/cpython/pull/131438
        if USING_ZLIB_NG and QPDF_AVAILABLE:
            ignore_id_changes = True
        if isinstance(expected, pathlib.Path):
            expected_pdf_path = expected
        else:
            expected_pdf_path = tmp_path / "expected.pdf"
            with expected_pdf_path.open("wb") as pdf_file:
                if isinstance(expected, (bytes, bytearray)):
                    pdf_file.write(expected)
                else:
                    expected.set_creation_date(EPOCH)
                    expected.output(pdf_file, linearize=linearize)
        actual_pdf_path = tmp_path / "actual.pdf"
        with actual_pdf_path.open("wb") as pdf_file:
            actual_pdf.output(pdf_file, linearize=linearize)
        if QPDF_AVAILABLE:  # Favor qpdf-based comparison, as it helps a lot debugging:
            actual_qpdf = _qpdf(actual_pdf_path)
            expected_qpdf = _qpdf(expected_pdf_path)
            (tmp_path / "actual_qpdf.pdf").write_bytes(actual_qpdf)
            (tmp_path / "expected_qpdf.pdf").write_bytes(expected_qpdf)
            actual_lines = actual_qpdf.splitlines()
            expected_lines = expected_qpdf.splitlines()
            if ignore_id_changes:
                actual_lines = filter_out_doc_id(actual_lines)
                expected_lines = filter_out_doc_id(expected_lines)
            if ignore_original_obj_ids:
                actual_lines = filter_out_original_obj_ids(actual_lines)
                expected_lines = filter_out_original_obj_ids(expected_lines)
            if ignore_xref_offsets:
                actual_lines = filter_out_xref_offsets(actual_lines)
                expected_lines = filter_out_xref_offsets(expected_lines)
            if actual_lines != expected_lines:
                # It is important to reduce the size of both list of bytes here,
                # to avoid .assertSequenceEqual to take forever to finish, that itself calls difflib.ndiff,
                # that has cubic complexity from this comment by Tim Peters: https://bugs.python.org/issue6931#msg223459
                actual_lines = subst_streams_with_hashes(actual_lines)
                expected_lines = subst_streams_with_hashes(expected_lines)
            assert actual_lines == expected_lines
            if linearize:
                _run_cmd("qpdf", "--check-linearization", str(actual_pdf_path))
        else:  # Fallback to hash comparison
            actual_hash = hashlib.md5(actual_pdf_path.read_bytes()).hexdigest()
            expected_hash = hashlib.md5(expected_pdf_path.read_bytes()).hexdigest()
    
>           assert actual_hash == expected_hash, f"{actual_hash} != {expected_hash}"
E           AssertionError: 6732d6d8b5c10606bbcda99fc822c94c != c7b6e70b4b6b72d1b464c65cce7fab22
E           assert '6732d6d8b5c1...da99fc822c94c' == 'c7b6e70b4b6b...4c65cce7fab22'
E             
E             - c7b6e70b4b6b72d1b464c65cce7fab22
E             + 6732d6d8b5c10606bbcda99fc822c94c

test/conftest.py:179: AssertionError
=============================== warnings summary ===============================
test/conftest.py:29
  /build/source/test/conftest.py:29: UserWarning: qpdf command not available on the $PATH, falling back to hash-based comparisons in tests
    warnings.warn(

test/image/test_load_image.py::test_svg_image_per_call_policy_override_applies_to_nested_resources
  /build/source/test/image/test_load_image.py:363: UserWarning: <svg> has no "viewBox", using its "width" & "height" as default "viewBox"
    pdf.image(

test/image/test_vector_image.py::test_svg_image_no_viewbox
  /build/source/test/image/test_vector_image.py:44: UserWarning: <svg> has no "viewBox", using its "width" & "height" as default "viewBox"
    img = pdf.image(SVG_SRCDIR / "simple_rect_no_viewbox.svg")

test/image/test_vector_image.py::test_svg_image_with_custom_width_and_no_viewbox
  /build/source/test/image/test_vector_image.py:74: UserWarning: <svg> has no "viewBox", using its "width" & "height" as default "viewBox"
    img = pdf.image(SVG_SRCDIR / "simple_rect_no_viewbox.svg", w=60)

test/image/test_vector_image.py::test_svg_image_with_custom_size_and_no_viewbox
  /build/source/test/image/test_vector_image.py:105: UserWarning: <svg> has no "viewBox", using its "width" & "height" as default "viewBox"
    img = pdf.image(SVG_SRCDIR / "simple_rect_no_viewbox.svg", x=50, y=50, w=30, h=60)

test/image/test_vector_image.py::test_svg_image_style_inherited_from_fpdf
  /build/source/test/image/test_vector_image.py:139: UserWarning: <svg> has no "viewBox", using its "width" & "height" as default "viewBox"
    pdf.image(

test/image/test_vector_image.py::test_svg_image_from_bytesio
  /build/source/test/image/test_vector_image.py:152: UserWarning: <svg> has no "viewBox", using its "width" & "height" as default "viewBox"
    pdf.image(

test/image/test_vector_image.py::test_svg_image_from_bytes
  /build/source/test/image/test_vector_image.py:165: UserWarning: <svg> has no "viewBox", using its "width" & "height" as default "viewBox"
    pdf.image(

test/text/test_multi_cell.py::test_multi_cell_j_paragraphs
  /build/source/fpdf/fpdf.py:261: UserWarning: Dimensions for page format A5 were fixed in release 2.8.5
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/image/test_full_page_image.py::test_image_with_explicit_dimensions - AssertionError: 6732d6d8b5c10606bbcda99fc822c94c != c7b6e70b4b6b72d1b464c65...
= 1 failed, 1780 passed, 2 skipped, 4 deselected, 1 xfailed, 9 warnings in 181.47s (0:03:01) =
lines 2253-2298/2298 (END)
```
### Additional context

related to https://github.com/NixOS/nixpkgs/issues/577781

the previous 2.8.5 build also failed

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.05 (Yarara), 26.05.20261025.1f607aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/g36zcl1fwsrbg2yfh4ml4f3b9lkq3v1v-source`

### Notify maintainers

@jfvillablanca

maintainers of packages that depend on it
@pacien
@leona-ya @SuperSandro2000 @erikarvstedt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/581179

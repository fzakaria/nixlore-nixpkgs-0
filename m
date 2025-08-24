From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pypdfium2: 4.30.1 -> 5.0.0
Date: Sun, 24 Aug 2025 01:47:25 +0000
Message-ID: <436330.c3217566623@nixpkgs.nixlore.dev>
In-Reply-To: <436330@nixpkgs.nixlore.dev>
References: <436330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436330#issuecomment-3217566623
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail with:

```
============================= test session starts ==============================
platform darwin -- Python 3.13.6, pytest-8.4.1, pluggy-1.6.0
rootdir: /private/tmp/nix-build-python3.13-pypdfium2-5.0.0b2.drv-0/source
configfile: pyproject.toml
collected 159 items                                                            

tests/test_attachments.py .                                              [  0%]
tests/test_cli.py ...............                                        [ 10%]
tests/test_document.py ..........................                        [ 26%]
tests/test_misc.py ..FFFFF......F............s                           [ 43%]
tests/test_nup.py .                                                      [ 44%]
tests/test_opener.py .........                                           [ 49%]
tests/test_page.py ......                                                [ 53%]
tests/test_pageobjects.py ..........                                     [ 59%]
tests/test_rendering.py ............................................     [ 87%]
tests/test_saving.py ..........                                          [ 93%]
tests/test_textpage.py ........                                          [ 98%]
tests/test_toc.py ..                                                     [100%]

=================================== FAILURES ===================================
_________________ test_const_converters[mapping0-True-items0] __________________

mapping = {1: 1, 2: 3, 3: 4, 4: 4}, use_keys = True, items = [2, 4, 5, 3, 1]

    @pytest.mark.parametrize(
        ["mapping", "use_keys", "items"],
        [
            (pdfium_i.BitmapTypeToNChannels,   True,  BitmapNsp),
            (pdfium_i.BitmapTypeToStr,         True,  BitmapNsp),
            (pdfium_i.BitmapTypeToStrReverse,  True,  BitmapNsp),
            (pdfium_i.BitmapStrToConst,        False, BitmapNsp),
            (pdfium_i.BitmapStrReverseToConst, False, BitmapNsp),
            (pdfium_i.FormTypeToStr,           True,  _filter("FORMTYPE_", [pdfium_c.FORMTYPE_COUNT])),
            (pdfium_i.ColorspaceToStr,         True,  _filter("FPDF_COLORSPACE_")),
            (pdfium_i.ViewmodeToStr,           True,  _filter("PDFDEST_VIEW_")),
            (pdfium_i.ObjectTypeToStr,         True,  PageObjNsp),
            (pdfium_i.ObjectTypeToConst,       False, PageObjNsp),
            (pdfium_i.PageModeToStr,           True,  _filter("PAGEMODE_")),
            (ErrorMapping,                     True,  _filter("FPDF_ERR_")),
            (pdfium_i.UnsupportedInfoToStr,    True,  _filter("FPDF_UNSP_")),
        ]
    )
    def test_const_converters(mapping, use_keys, items):
    
>       assert len(mapping) == len(items)
E       assert 4 == 5
E        +  where 4 = len({1: 1, 2: 3, 3: 4, 4: 4})
E        +  and   5 = len([2, 4, 5, 3, 1])

tests/test_misc.py:73: AssertionError
_________________ test_const_converters[mapping1-True-items1] __________________

mapping = {1: 'L', 2: 'BGR', 3: 'BGRX', 4: 'BGRA'}, use_keys = True
items = [2, 4, 5, 3, 1]

    @pytest.mark.parametrize(
        ["mapping", "use_keys", "items"],
        [
            (pdfium_i.BitmapTypeToNChannels,   True,  BitmapNsp),
            (pdfium_i.BitmapTypeToStr,         True,  BitmapNsp),
            (pdfium_i.BitmapTypeToStrReverse,  True,  BitmapNsp),
            (pdfium_i.BitmapStrToConst,        False, BitmapNsp),
            (pdfium_i.BitmapStrReverseToConst, False, BitmapNsp),
            (pdfium_i.FormTypeToStr,           True,  _filter("FORMTYPE_", [pdfium_c.FORMTYPE_COUNT])),
            (pdfium_i.ColorspaceToStr,         True,  _filter("FPDF_COLORSPACE_")),
            (pdfium_i.ViewmodeToStr,           True,  _filter("PDFDEST_VIEW_")),
            (pdfium_i.ObjectTypeToStr,         True,  PageObjNsp),
            (pdfium_i.ObjectTypeToConst,       False, PageObjNsp),
            (pdfium_i.PageModeToStr,           True,  _filter("PAGEMODE_")),
            (ErrorMapping,                     True,  _filter("FPDF_ERR_")),
            (pdfium_i.UnsupportedInfoToStr,    True,  _filter("FPDF_UNSP_")),
        ]
    )
    def test_const_converters(mapping, use_keys, items):
    
>       assert len(mapping) == len(items)
E       AssertionError: assert 4 == 5
E        +  where 4 = len({1: 'L', 2: 'BGR', 3: 'BGRX', 4: 'BGRA'})
E        +  and   5 = len([2, 4, 5, 3, 1])

tests/test_misc.py:73: AssertionError
_________________ test_const_converters[mapping2-True-items2] __________________

mapping = {1: 'L', 2: 'RGB', 3: 'RGBX', 4: 'RGBA'}, use_keys = True
items = [2, 4, 5, 3, 1]

    @pytest.mark.parametrize(
        ["mapping", "use_keys", "items"],
        [
            (pdfium_i.BitmapTypeToNChannels,   True,  BitmapNsp),
            (pdfium_i.BitmapTypeToStr,         True,  BitmapNsp),
            (pdfium_i.BitmapTypeToStrReverse,  True,  BitmapNsp),
            (pdfium_i.BitmapStrToConst,        False, BitmapNsp),
            (pdfium_i.BitmapStrReverseToConst, False, BitmapNsp),
            (pdfium_i.FormTypeToStr,           True,  _filter("FORMTYPE_", [pdfium_c.FORMTYPE_COUNT])),
            (pdfium_i.ColorspaceToStr,         True,  _filter("FPDF_COLORSPACE_")),
            (pdfium_i.ViewmodeToStr,           True,  _filter("PDFDEST_VIEW_")),
            (pdfium_i.ObjectTypeToStr,         True,  PageObjNsp),
            (pdfium_i.ObjectTypeToConst,       False, PageObjNsp),
            (pdfium_i.PageModeToStr,           True,  _filter("PAGEMODE_")),
            (ErrorMapping,                     True,  _filter("FPDF_ERR_")),
            (pdfium_i.UnsupportedInfoToStr,    True,  _filter("FPDF_UNSP_")),
        ]
    )
    def test_const_converters(mapping, use_keys, items):
    
>       assert len(mapping) == len(items)
E       AssertionError: assert 4 == 5
E        +  where 4 = len({1: 'L', 2: 'RGB', 3: 'RGBX', 4: 'RGBA'})
E        +  and   5 = len([2, 4, 5, 3, 1])

tests/test_misc.py:73: AssertionError
_________________ test_const_converters[mapping3-False-items3] _________________

mapping = {'BGR': 2, 'BGRA': 4, 'BGRX': 3, 'L': 1}, use_keys = False
items = [2, 4, 5, 3, 1]

    @pytest.mark.parametrize(
        ["mapping", "use_keys", "items"],
        [
            (pdfium_i.BitmapTypeToNChannels,   True,  BitmapNsp),
            (pdfium_i.BitmapTypeToStr,         True,  BitmapNsp),
            (pdfium_i.BitmapTypeToStrReverse,  True,  BitmapNsp),
            (pdfium_i.BitmapStrToConst,        False, BitmapNsp),
            (pdfium_i.BitmapStrReverseToConst, False, BitmapNsp),
            (pdfium_i.FormTypeToStr,           True,  _filter("FORMTYPE_", [pdfium_c.FORMTYPE_COUNT])),
            (pdfium_i.ColorspaceToStr,         True,  _filter("FPDF_COLORSPACE_")),
            (pdfium_i.ViewmodeToStr,           True,  _filter("PDFDEST_VIEW_")),
            (pdfium_i.ObjectTypeToStr,         True,  PageObjNsp),
            (pdfium_i.ObjectTypeToConst,       False, PageObjNsp),
            (pdfium_i.PageModeToStr,           True,  _filter("PAGEMODE_")),
            (ErrorMapping,                     True,  _filter("FPDF_ERR_")),
            (pdfium_i.UnsupportedInfoToStr,    True,  _filter("FPDF_UNSP_")),
        ]
    )
    def test_const_converters(mapping, use_keys, items):
    
>       assert len(mapping) == len(items)
E       AssertionError: assert 4 == 5
E        +  where 4 = len({'BGR': 2, 'BGRA': 4, 'BGRX': 3, 'L': 1})
E        +  and   5 = len([2, 4, 5, 3, 1])

tests/test_misc.py:73: AssertionError
_________________ test_const_converters[mapping4-False-items4] _________________

mapping = {'L': 1, 'RGB': 2, 'RGBA': 4, 'RGBX': 3}, use_keys = False
items = [2, 4, 5, 3, 1]

    @pytest.mark.parametrize(
        ["mapping", "use_keys", "items"],
        [
            (pdfium_i.BitmapTypeToNChannels,   True,  BitmapNsp),
            (pdfium_i.BitmapTypeToStr,         True,  BitmapNsp),
            (pdfium_i.BitmapTypeToStrReverse,  True,  BitmapNsp),
            (pdfium_i.BitmapStrToConst,        False, BitmapNsp),
            (pdfium_i.BitmapStrReverseToConst, False, BitmapNsp),
            (pdfium_i.FormTypeToStr,           True,  _filter("FORMTYPE_", [pdfium_c.FORMTYPE_COUNT])),
            (pdfium_i.ColorspaceToStr,         True,  _filter("FPDF_COLORSPACE_")),
            (pdfium_i.ViewmodeToStr,           True,  _filter("PDFDEST_VIEW_")),
            (pdfium_i.ObjectTypeToStr,         True,  PageObjNsp),
            (pdfium_i.ObjectTypeToConst,       False, PageObjNsp),
            (pdfium_i.PageModeToStr,           True,  _filter("PAGEMODE_")),
            (ErrorMapping,                     True,  _filter("FPDF_ERR_")),
            (pdfium_i.UnsupportedInfoToStr,    True,  _filter("FPDF_UNSP_")),
        ]
    )
    def test_const_converters(mapping, use_keys, items):
    
>       assert len(mapping) == len(items)
E       AssertionError: assert 4 == 5
E        +  where 4 = len({'L': 1, 'RGB': 2, 'RGBA': 4, 'RGBX': 3})
E        +  and   5 = len([2, 4, 5, 3, 1])

tests/test_misc.py:73: AssertionError
________________ test_const_converters[mapping11-True-items11] _________________

mapping = {0: 'Success', 1: 'Unknown error', 2: 'File access error', 3: 'Data format error', 4: 'Incorrect password error', 5: 'Unsupported security scheme error', 6: 'Pa
ge not found or content error'}
use_keys = True, items = [2, 3, 6, 4, 5, 0, ...]

    @pytest.mark.parametrize(
        ["mapping", "use_keys", "items"],
        [
            (pdfium_i.BitmapTypeToNChannels,   True,  BitmapNsp),
            (pdfium_i.BitmapTypeToStr,         True,  BitmapNsp),
            (pdfium_i.BitmapTypeToStrReverse,  True,  BitmapNsp),
            (pdfium_i.BitmapStrToConst,        False, BitmapNsp),
            (pdfium_i.BitmapStrReverseToConst, False, BitmapNsp),
            (pdfium_i.FormTypeToStr,           True,  _filter("FORMTYPE_", [pdfium_c.FORMTYPE_COUNT])),
            (pdfium_i.ColorspaceToStr,         True,  _filter("FPDF_COLORSPACE_")),
            (pdfium_i.ViewmodeToStr,           True,  _filter("PDFDEST_VIEW_")),
            (pdfium_i.ObjectTypeToStr,         True,  PageObjNsp),
            (pdfium_i.ObjectTypeToConst,       False, PageObjNsp),
            (pdfium_i.PageModeToStr,           True,  _filter("PAGEMODE_")),
            (ErrorMapping,                     True,  _filter("FPDF_ERR_")),
            (pdfium_i.UnsupportedInfoToStr,    True,  _filter("FPDF_UNSP_")),
        ]
    )
    def test_const_converters(mapping, use_keys, items):
    
>       assert len(mapping) == len(items)
E       AssertionError: assert 7 == 9
E        +  where 7 = len({0: 'Success', 1: 'Unknown error', 2: 'File access error', 3: 'Data format error', 4: 'Incorrect password error', 5: 'Unsupported security schem
e error', 6: 'Page not found or content error'})
E        +  and   9 = len([2, 3, 6, 4, 5, 0, ...])

tests/test_misc.py:73: AssertionError
=============================== warnings summary ===============================
tests/test_rendering.py::test_render_pil_numpy_eq
tests/test_rendering.py::test_render_pil_numpy_eq
tests/test_rendering.py::test_render_pil_numpy_eq
  /private/tmp/nix-build-python3.13-pypdfium2-5.0.0b2.drv-0/source/tests/test_rendering.py:249: DeprecationWarning: 'mode' parameter is deprecated and will be removed in 
Pillow 13 (2026-10-15)
    pil_image_from_array = PIL.Image.fromarray(np_array, mode="RGBX")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_misc.py::test_const_converters[mapping0-True-items0] - assert 4 == 5
FAILED tests/test_misc.py::test_const_converters[mapping1-True-items1] - AssertionError: assert 4 == 5
FAILED tests/test_misc.py::test_const_converters[mapping2-True-items2] - AssertionError: assert 4 == 5
FAILED tests/test_misc.py::test_const_converters[mapping3-False-items3] - AssertionError: assert 4 == 5
FAILED tests/test_misc.py::test_const_converters[mapping4-False-items4] - AssertionError: assert 4 == 5
FAILED tests/test_misc.py::test_const_converters[mapping11-True-items11] - AssertionError: assert 7 == 9
============= 6 failed, 152 passed, 1 skipped, 3 warnings in 0.55s =============


```

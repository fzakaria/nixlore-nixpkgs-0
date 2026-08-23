From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Sun, 23 Aug 2026 18:40:45 +0000
Message-ID: <513864.c5387790029@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-5387790029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and we broke a test 😬 

```
python3.14-pypdfium2>
python3.14-pypdfium2> =================================== FAILURES ===================================
python3.14-pypdfium2> __________________________ test_open_garbled_filename __________________________
python3.14-pypdfium2>
python3.14-pypdfium2>     @pytest.mark.skipif(not sys.platform.startswith("linux"), reason="Specific to Linux")
python3.14-pypdfium2>     def test_open_garbled_filename():
python3.14-pypdfium2>
python3.14-pypdfium2>         garbled_name = "CONTRATO DE LOCA\udcc7\udcc3O.pdf"
python3.14-pypdfium2>         garbled_name_b = os.fsencode(garbled_name)
python3.14-pypdfium2>         assert garbled_name_b == b"CONTRATO DE LOCA\xc7\xc3O.pdf"
python3.14-pypdfium2>         assert garbled_name_b == garbled_name.encode("utf-8", "surrogateescape")
python3.14-pypdfium2>
python3.14-pypdfium2>         garbled_path = OutputDir/garbled_name
python3.14-pypdfium2>         new_pdf = pdfium.PdfDocument.new()
python3.14-pypdfium2>         new_pdf.new_page(100, 100)
python3.14-pypdfium2> >       with open(os.fsencode(garbled_path), "wb") as f:
python3.14-pypdfium2>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.14-pypdfium2> E       OSError: [Errno 84] Invalid or incomplete multibyte or wide character: b'/build/source/tests/output/CONTRATO DE LOCA\xc7\xc3O.pdf'
python3.14-pypdfium2>
python3.14-pypdfium2> tests/test_opener.py:155: OSError
python3.14-pypdfium2> =============================== warnings summary ===============================
python3.14-pypdfium2> ../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
python3.14-pypdfium2>   /nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124: PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
python3.14-pypdfium2>   Test: tests/test_document.py::test_open_encrypted, argvalues type: generator
python3.14-pypdfium2>   Please convert to a list or tuple.
python3.14-pypdfium2>   See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
python3.14-pypdfium2>     metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)
python3.14-pypdfium2>
python3.14-pypdfium2> ../../nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124
python3.14-pypdfium2>   /nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/python.py:124: PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
python3.14-pypdfium2>   Test: tests/test_document.py::test_open_with_excessive_password, argvalues type: generator
python3.14-pypdfium2>   Please convert to a list or tuple.
python3.14-pypdfium2>   See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
python3.14-pypdfium2>     metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)
python3.14-pypdfium2>
python3.14-pypdfium2> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
python3.14-pypdfium2> =========================== short test summary info ============================
python3.14-pypdfium2> FAILED tests/test_opener.py::test_open_garbled_filename - OSError: [Errno 84] Invalid or incomplete multibyte or wide character: b'/b...
python3.14-pypdfium2> ============= 1 failed, 166 passed, 1 skipped, 2 warnings in 0.71s =============
error: Cannot build '/nix/store/a96j5by1ilpf59ygfg6cxd3im0z4af3a-python3.14-pypdfium2-5.7.0.drv'.
```

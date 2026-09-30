From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nitrokey: 0.4.2 -> 0.5.0
Date: Wed, 30 Sep 2026 07:28:49 +0000
Message-ID: <568396.rc4141953887@nixpkgs.nixlore.dev>
In-Reply-To: <568396.rc4139211411@nixpkgs.nixlore.dev>
References: <568396@nixpkgs.nixlore.dev> <568396.rc4139211411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568396#discussion_r4141953887
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nitrokey/default.nix b/pkgs/development/python-modules/nitrokey/default.nix
> @@ -43,6 +44,12 @@ buildPythonPackage rec {
> [...]
> +  optional-dependencies = {
> +    ccid = [
> +      pyscard
> +    ];
> +  };
> +
>    # no tests
>    doCheck = false;

I tried, but then tests fail.
```
python3.14-nitrokey> Executing pytestCheckPhase
python3.14-nitrokey> pytest flags: -m pytest
python3.14-nitrokey> ============================= test session starts ==============================
python3.14-nitrokey> platform linux -- Python 3.14.7, pytest-9.1.1, pluggy-1.6.0
python3.14-nitrokey> rootdir: /build/source
python3.14-nitrokey> configfile: pyproject.toml
python3.14-nitrokey> collected 10 items
python3.14-nitrokey>
python3.14-nitrokey> tests/test_firmware.py ...                                               [ 30%]
python3.14-nitrokey> tests/test_nrffunctionality.py .                                         [ 40%]
python3.14-nitrokey> tests/test_otp_uri.py ..                                                 [ 60%]
python3.14-nitrokey> tests/test_password_conversion.py EE..                                   [100%]
python3.14-nitrokey>
python3.14-nitrokey> ==================================== ERRORS ====================================
python3.14-nitrokey> _______________________ ERROR at setup of test_equality ________________________
python3.14-nitrokey> file /build/source/tests/test_password_conversion.py, line 25
python3.14-nitrokey>   def test_equality(item: Item, pr: PasswordRepresentation) -> None:
python3.14-nitrokey> E       fixture 'item' not found
python3.14-nitrokey> >       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, capteesys, doctest_namespace, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, subtests, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory
python3.14-nitrokey> >       use 'pytest --fixtures [testpath]' for help on them.
python3.14-nitrokey>
python3.14-nitrokey> /build/source/tests/test_password_conversion.py:25
python3.14-nitrokey> _____________________ ERROR at setup of test_list_equality _____________________
python3.14-nitrokey> file /build/source/tests/test_password_conversion.py, line 48
python3.14-nitrokey>   def test_list_equality(item_list: List[Item], pr_list: List[PasswordRepresentation]) -> None:
python3.14-nitrokey> E       fixture 'item_list' not found
python3.14-nitrokey> >       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, capteesys, doctest_namespace, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, subtests, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory
python3.14-nitrokey> >       use 'pytest --fixtures [testpath]' for help on them.
python3.14-nitrokey>
python3.14-nitrokey> /build/source/tests/test_password_conversion.py:48
python3.14-nitrokey> =========================== short test summary info ============================
python3.14-nitrokey> ERROR tests/test_password_conversion.py::test_equality
python3.14-nitrokey> ERROR tests/test_password_conversion.py::test_list_equality
python3.14-nitrokey> ========================= 8 passed, 2 errors in 0.47s ==========================
```

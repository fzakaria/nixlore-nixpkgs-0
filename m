From: "frlan" <frlan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipx: Tests failing
Date: Wed, 16 Sep 2026 11:00:59 +0000
Message-ID: <563849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563849
X-GitHub-Login: frlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

pipx is failing to install while executing tests.

### Steps to reproduce

e.g. nix-shell -p pipx

### Expected behaviour

Building ;)

### Screenshots

_No response_

### Relevant log output
```console
➜  ~ nix-store -l /nix/store/xmscmlbaq37ymycipvhgx7mxb3dn2za3-python3.13-pipx-1.8.0.drv

            ),
            (
                "nox[extra]@https://github.com/ambv/black/archive/18.9b0.zip",
                "black",
                "black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip",
            ),
        ],
    )
    def test_fix_package_name(package_spec_in, package_name, package_spec_out):
>       assert fix_package_name(package_spec_in, package_name) == package_spec_out
E       AssertionError: assert 'black @ http...ve/18.9b0.zip' == 'black@ https...ve/18.9b0.zip'
E         
E         - black@ https://github.com/ambv/black/archive/18.9b0.zip
E         + black @ https://github.com/ambv/black/archive/18.9b0.zip
E         ?      +

tests/test_package_specifier.py:52: AssertionError
----------------------------- Captured stderr call -----------------------------
pipx >(fix_package_name:250): ⚠️  Name supplied in package specifier was 'nox' but package found has name
    'black'. Using 'black'.
------------------------------ Captured log call -------------------------------
WARNING  pipx.package_specifier:package_specifier.py:250 ⚠️  Name supplied in package specifier was 'nox' but package found has name
    'black'. Using 'black'.
_ test_fix_package_name[nox[extra]@https://github.com/ambv/black/archive/18.9b0.zip-black-black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip] _

package_spec_in = 'nox[extra]@https://github.com/ambv/black/archive/18.9b0.zip'
package_name = 'black'
package_spec_out = 'black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip'

    @pytest.mark.parametrize(
        "package_spec_in,package_name,package_spec_out",
        [
            (
                "https://github.com/ambv/black/archive/18.9b0.zip",
                "black",
                "https://github.com/ambv/black/archive/18.9b0.zip",
            ),
            (
                "nox@https://github.com/ambv/black/archive/18.9b0.zip",
                "black",
                "black@ https://github.com/ambv/black/archive/18.9b0.zip",
            ),
            (
                "nox[extra]@https://github.com/ambv/black/archive/18.9b0.zip",
                "black",
                "black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip",
            ),
        ],
    )
    def test_fix_package_name(package_spec_in, package_name, package_spec_out):
>       assert fix_package_name(package_spec_in, package_name) == package_spec_out
E       AssertionError: assert 'black[extra]...ve/18.9b0.zip' == 'black[extra]...ve/18.9b0.zip'
E         
E         - black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip
E         + black[extra] @ https://github.com/ambv/black/archive/18.9b0.zip
E         ?             +

tests/test_package_specifier.py:52: AssertionError
----------------------------- Captured stderr call -----------------------------
pipx >(fix_package_name:250): ⚠️  Name supplied in package specifier was 'nox' but package found has name
    'black'. Using 'black'.
------------------------------ Captured log call -------------------------------
WARNING  pipx.package_specifier:package_specifier.py:250 ⚠️  Name supplied in package specifier was 'nox' but package found has name
    'black'. Using 'black'.
_ test_parse_specifier_for_metadata[nox@git+https://github.com/cs01/nox.git@5ea70723e9e6-nox@ git+https://github.com/cs01/nox.git@5ea70723e9e6-True] _

package_spec_in = 'nox@git+https://github.com/cs01/nox.git@5ea70723e9e6'
package_or_url_correct = 'nox@ git+https://github.com/cs01/nox.git@5ea70723e9e6'
valid_spec = True
monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x10b238130>
root = PosixPath('/private/tmp/nix-build-python3.13-pipx-1.8.0.drv-0/source')

    @pytest.mark.parametrize(
        "package_spec_in,package_or_url_correct,valid_spec",
        [
            ("pipx", "pipx", True),
            ("PiPx_stylized.name", "pipx-stylized-name", True),
            ("pipx==0.15.0", "pipx==0.15.0", True),
            ("pipx>=0.15.0", "pipx>=0.15.0", True),
            ("pipx<=0.15.0", "pipx<=0.15.0", True),
            ('pipx;python_version>="3.6"', "pipx", True),
            ('pipx==0.15.0;python_version>="3.6"', "pipx==0.15.0", True),
            ("pipx[extra1]", "pipx[extra1]", True),
            ("pipx[extra1, extra2]", "pipx[extra1,extra2]", True),
            ("src/pipx", str((_ROOT / "src" / "pipx").resolve()), True),
            (
                "git+https://github.com/cs01/nox.git@5ea70723e9e6",
                "git+https://github.com/cs01/nox.git@5ea70723e9e6",
                True,
            ),
            (
                "nox@git+https://github.com/cs01/nox.git@5ea70723e9e6",
                "nox@ git+https://github.com/cs01/nox.git@5ea70723e9e6",
                True,
            ),
            (
                "https://github.com/ambv/black/archive/18.9b0.zip",
                "https://github.com/ambv/black/archive/18.9b0.zip",
                True,
            ),
            (
                "black@https://github.com/ambv/black/archive/18.9b0.zip",
                "black@ https://github.com/ambv/black/archive/18.9b0.zip",
                True,
            ),
            (
                "black @ https://github.com/ambv/black/archive/18.9b0.zip",
                "black@ https://github.com/ambv/black/archive/18.9b0.zip",
                True,
            ),
            (
                "black[extra] @ https://github.com/ambv/black/archive/18.9b0.zip",
                "black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip",
                True,
            ),
            (
                'my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git ; python_version<"3.8"',
                "my-project[cli]@ git+ssh://git@bitbucket.org/my-company/myproject.git",
                True,
            ),
            ("path/doesnt/exist", "non-existent-path", False),
            (
                "https:/github.com/ambv/black/archive/18.9b0.zip",
                "URL-syntax-error-slash",
                False,
            ),
        ],
    )
    def test_parse_specifier_for_metadata(package_spec_in, package_or_url_correct, valid_spec, monkeypatch, root):
        monkeypatch.chdir(root)
        if valid_spec:
            package_or_url = parse_specifier_for_metadata(package_spec_in)
>           assert package_or_url == package_or_url_correct
E           AssertionError: assert 'nox @ git+ht...@5ea70723e9e6' == 'nox@ git+htt...@5ea70723e9e6'
E             
E             - nox@ git+https://github.com/cs01/nox.git@5ea70723e9e6
E             + nox @ git+https://github.com/cs01/nox.git@5ea70723e9e6
E             ?    +

tests/test_package_specifier.py:118: AssertionError
----------------------------- Captured stderr call -----------------------------
pipx >(_parsed_package_to_package_or_url:139): cleaned package spec: nox @ git+https://github.com/cs01/nox.git@5ea70723e9e6
------------------------------ Captured log call -------------------------------
INFO     pipx.package_specifier:package_specifier.py:139 cleaned package spec: nox @ git+https://github.com/cs01/nox.git@5ea70723e9e6
_ test_parse_specifier_for_metadata[black@https://github.com/ambv/black/archive/18.9b0.zip-black@ https://github.com/ambv/black/archive/18.9b0.zip-True] _

package_spec_in = 'black@https://github.com/ambv/black/archive/18.9b0.zip'
package_or_url_correct = 'black@ https://github.com/ambv/black/archive/18.9b0.zip'
valid_spec = True
monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x10b238210>
root = PosixPath('/private/tmp/nix-build-python3.13-pipx-1.8.0.drv-0/source')

    @pytest.mark.parametrize(
        "package_spec_in,package_or_url_correct,valid_spec",
        [
            ("pipx", "pipx", True),
            ("PiPx_stylized.name", "pipx-stylized-name", True),
            ("pipx==0.15.0", "pipx==0.15.0", True),
            ("pipx>=0.15.0", "pipx>=0.15.0", True),
            ("pipx<=0.15.0", "pipx<=0.15.0", True),
            ('pipx;python_version>="3.6"', "pipx", True),
            ('pipx==0.15.0;python_version>="3.6"', "pipx==0.15.0", True),
            ("pipx[extra1]", "pipx[extra1]", True),
            ("pipx[extra1, extra2]", "pipx[extra1,extra2]", True),
            ("src/pipx", str((_ROOT / "src" / "pipx").resolve()), True),
            (
                "git+https://github.com/cs01/nox.git@5ea70723e9e6",
                "git+https://github.com/cs01/nox.git@5ea70723e9e6",
                True,
            ),
            (
                "nox@git+https://github.com/cs01/nox.git@5ea70723e9e6",
                "nox@ git+https://github.com/cs01/nox.git@5ea70723e9e6",
                True,
            ),
            (
                "https://github.com/ambv/black/archive/18.9b0.zip",
                "https://github.com/ambv/black/archive/18.9b0.zip",
                True,
            ),
            (
                "black@https://github.com/ambv/black/archive/18.9b0.zip",
                "black@ https://github.com/ambv/black/archive/18.9b0.zip",
                True,
            ),
            (
                "black @ https://github.com/ambv/black/archive/18.9b0.zip",
                "black@ https://github.com/ambv/black/archive/18.9b0.zip",
                True,
            ),
            (
                "black[extra] @ https://github.com/ambv/black/archive/18.9b0.zip",
                "black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip",
                True,
            ),
            (
                'my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git ; python_version<"3.8"',
                "my-project[cli]@ git+ssh://git@bitbucket.org/my-company/myproject.git",
                True,
            ),
            ("path/doesnt/exist", "non-existent-path", False),
            (
                "https:/github.com/ambv/black/archive/18.9b0.zip",
                "URL-syntax-error-slash",
                False,
            ),
        ],
    )
    def test_parse_specifier_for_metadata(package_spec_in, package_or_url_correct, valid_spec, monkeypatch, root):
        monkeypatch.chdir(root)
        if valid_spec:
            package_or_url = parse_specifier_for_metadata(package_spec_in)
>           assert package_or_url == package_or_url_correct
E           AssertionError: assert 'black @ http...ve/18.9b0.zip' == 'black@ https...ve/18.9b0.zip'
E             
E             - black@ https://github.com/ambv/black/archive/18.9b0.zip
E             + black @ https://github.com/ambv/black/archive/18.9b0.zip
E             ?      +

tests/test_package_specifier.py:118: AssertionError
----------------------------- Captured stderr call -----------------------------
pipx >(_parsed_package_to_package_or_url:139): cleaned package spec: black @ https://github.com/ambv/black/archive/18.9b0.zip
------------------------------ Captured log call -------------------------------
INFO     pipx.package_specifier:package_specifier.py:139 cleaned package spec: black @ https://github.com/ambv/black/archive/18.9b0.zip
_ test_parse_specifier_for_metadata[black @ https://github.com/ambv/black/archive/18.9b0.zip-black@ https://github.com/ambv/black/archive/18.9b0.zip-True] _

package_spec_in = 'black @ https://github.com/ambv/black/archive/18.9b0.zip'
package_or_url_correct = 'black@ https://github.com/ambv/black/archive/18.9b0.zip'
valid_spec = True
monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x10b2d3e00>
root = PosixPath('/private/tmp/nix-build-python3.13-pipx-1.8.0.drv-0/source')

    @pytest.mark.parametrize(
        "package_spec_in,package_or_url_correct,valid_spec",
        [
            ("pipx", "pipx", True),
            ("PiPx_stylized.name", "pipx-stylized-name", True),
            ("pipx==0.15.0", "pipx==0.15.0", True),
            ("pipx>=0.15.0", "pipx>=0.15.0", True),
            ("pipx<=0.15.0", "pipx<=0.15.0", True),
            ('pipx;python_version>="3.6"', "pipx", True),
            ('pipx==0.15.0;python_version>="3.6"', "pipx==0.15.0", True),
            ("pipx[extra1]", "pipx[extra1]", True),
            ("pipx[extra1, extra2]", "pipx[extra1,extra2]", True),
            ("src/pipx", str((_ROOT / "src" / "pipx").resolve()), True),
            (
                "git+https://github.com/cs01/nox.git@5ea70723e9e6",
                "git+https://github.com/cs01/nox.git@5ea70723e9e6",
                True,
            ),
            (
                "nox@git+https://github.com/cs01/nox.git@5ea70723e9e6",
                "nox@ git+https://github.com/cs01/nox.git@5ea70723e9e6",
                True,
            ),
            (
                "https://github.com/ambv/black/archive/18.9b0.zip",
                "https://github.com/ambv/black/archive/18.9b0.zip",
                True,e-bin-bytecode-hook.sh
            ),build-hook
            (ldPhase
                "black@https://github.com/ambv/black/archive/18.9b0.zip",
                "black@ https://github.com/ambv/black/archive/18.9b0.zip",
                True,-hook
            ),allPhase
            (on-imports-check-hook.sh
                "black @ https://github.com/ambv/black/archive/18.9b0.zip",
                "black@ https://github.com/ambv/black/archive/18.9b0.zip",
                True,-conflicts-hook.sh
            ),t-check-hook
            (heckPhase
                "black[extra] @ https://github.com/ambv/black/archive/18.9b0.zip",
                "black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip",
                True,ive /nix/store/ld0x1swihv8zqc0h25l5a9s84pi0wb73-source
            ), source
            (E_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_upgrade_shared.py"
                'my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git ; python_version<"3.8"',
                "my-project[cli]@ git+ssh://git@bitbucket.org/my-company/myproject.git",
                True,AutotoolsGnuConfigScriptsPhase
            ),": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
            ("path/doesnt/exist", "non-existent-path", False),
            (n": "setPhase", "phase": "configurePhase" }
                "https:/github.com/ambv/black/archive/18.9b0.zip",
                "URL-syntax-error-slash",
                False,hase", "phase": "buildPhase" }
            ),BuildPhase
        ],TUPTOOLS_SCM_PRETEND_VERSION to 1.8.0
    )ding all tracked files automatically
    def test_parse_specifier_for_metadata(package_spec_in, package_or_url_correct, valid_spec, monkeypatch, root):
        monkeypatch.chdir(root)n --outdir dist/ --wheel
        if valid_spec:encies for wheel...
            package_or_url = parse_specifier_for_metadata(package_spec_in)
>           assert package_or_url == package_or_url_correct
E           AssertionError: assert 'black @ http...ve/18.9b0.zip' == 'black@ https...ve/18.9b0.zip'
E             ting pypaBuildPhase
E             - black@ https://github.com/ambv/black/archive/18.9b0.zip
E             + black @ https://github.com/ambv/black/archive/18.9b0.zip
E             ?      +eDepsCheck
Checking runtime dependencies for pipx-1.8.0-py3-none-any.whl
tests/test_package_specifier.py:118: AssertionError
----------------------------- Captured stderr call -----------------------------
pipx >(_parsed_package_to_package_or_url:139): cleaned package spec: black @ https://github.com/ambv/black/archive/18.9b0.zip
------------------------------ Captured log call -------------------------------
INFO     pipx.package_specifier:package_specifier.py:139 cleaned package spec: black @ https://github.com/ambv/black/archive/18.9b0.zip
_ test_parse_specifier_for_metadata[black[extra] @ https://github.com/ambv/black/archive/18.9b0.zip-black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip-True] _
Running phase: pythonOutputDistPhase
package_spec_in = 'black[extra] @ https://github.com/ambv/black/archive/18.9b0.zip'
package_or_url_correct = 'black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip'
valid_spec = Trueg pythonOutputDistPhase
monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x10b2d3700>
root = PosixPath('/private/tmp/nix-build-python3.13-pipx-1.8.0.drv-0/source')
:
    @pytest.mark.parametrize(
        "package_spec_in,package_or_url_correct,valid_spec",
        [
            ("pipx", "pipx", True),
            ("PiPx_stylized.name", "pipx-stylized-name", True),
            ("pipx==0.15.0", "pipx==0.15.0", True),
            ("pipx>=0.15.0", "pipx>=0.15.0", True),
            ("pipx<=0.15.0", "pipx<=0.15.0", True),
            ('pipx;python_version>="3.6"', "pipx", True),
            ('pipx==0.15.0;python_version>="3.6"', "pipx==0.15.0", True),
            ("pipx[extra1]", "pipx[extra1]", True),
            ("pipx[extra1, extra2]", "pipx[extra1,extra2]", True),
            ("src/pipx", str((_ROOT / "src" / "pipx").resolve()), True),
            (
                "git+https://github.com/cs01/nox.git@5ea70723e9e6",
                "git+https://github.com/cs01/nox.git@5ea70723e9e6",
                True,
            ),
            (
                "nox@git+https://github.com/cs01/nox.git@5ea70723e9e6",
                "nox@ git+https://github.com/cs01/nox.git@5ea70723e9e6",
                True,
            ),
            (
                "https://github.com/ambv/black/archive/18.9b0.zip",
                "https://github.com/ambv/black/archive/18.9b0.zip",
                True,
            ),
            (
                "black@https://github.com/ambv/black/archive/18.9b0.zip",
                "black@ https://github.com/ambv/black/archive/18.9b0.zip",
                True,
            ),
            (
                "black @ https://github.com/ambv/black/archive/18.9b0.zip",
                "black@ https://github.com/ambv/black/archive/18.9b0.zip",
                True,
            ),
            (
                "black[extra] @ https://github.com/ambv/black/archive/18.9b0.zip",
                "black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip",
                True,
            ),
            (
                'my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git ; python_version<"3.8"',
                "my-project[cli]@ git+ssh://git@bitbucket.org/my-company/myproject.git",
                True,
            ),
            ("path/doesnt/exist", "non-existent-path", False),
            (
                "https:/github.com/ambv/black/archive/18.9b0.zip",
                "URL-syntax-error-slash",
                False,
            ),
        ],
    )
    def test_parse_specifier_for_metadata(package_spec_in, package_or_url_correct, valid_spec, monkeypatch, root):
        monkeypatch.chdir(root)
        if valid_spec:
            package_or_url = parse_specifier_for_metadata(package_spec_in)
>           assert package_or_url == package_or_url_correct
E           AssertionError: assert 'black[extra]...ve/18.9b0.zip' == 'black[extra]...ve/18.9b0.zip'
E             
E             - black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip
E             + black[extra] @ https://github.com/ambv/black/archive/18.9b0.zip
E             ?             +

tests/test_package_specifier.py:118: AssertionError
----------------------------- Captured stderr call -----------------------------
pipx >(_parsed_package_to_package_or_url:139): cleaned package spec: black[extra] @ https://github.com/ambv/black/archive/18.9b0.zip
------------------------------ Captured log call -------------------------------
INFO     pipx.package_specifier:package_specifier.py:139 cleaned package spec: black[extra] @ https://github.com/ambv/black/archive/18.9b0.zip
_ test_parse_specifier_for_metadata[my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git ; python_version<"3.8"-my-project[cli]@ git+ssh://git@bitbucket.org/my-company/myproject.git-True] _

package_spec_in = 'my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git ; python_version<"3.8"'
package_or_url_correct = 'my-project[cli]@ git+ssh://git@bitbucket.org/my-company/myproject.git'
valid_spec = True
monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x10b22fbd0>
root = PosixPath('/private/tmp/nix-build-python3.13-pipx-1.8.0.drv-0/source')

    @pytest.mark.parametrize(
        "package_spec_in,package_or_url_correct,valid_spec",
        [
            ("pipx", "pipx", True),
            ("PiPx_stylized.name", "pipx-stylized-name", True),
            ("pipx==0.15.0", "pipx==0.15.0", True),
            ("pipx>=0.15.0", "pipx>=0.15.0", True),
            ("pipx<=0.15.0", "pipx<=0.15.0", True),
            ('pipx;python_version>="3.6"', "pipx", True),
            ('pipx==0.15.0;python_version>="3.6"', "pipx==0.15.0", True),
            ("pipx[extra1]", "pipx[extra1]", True),
            ("pipx[extra1, extra2]", "pipx[extra1,extra2]", True),
            ("src/pipx", str((_ROOT / "src" / "pipx").resolve()), True),
            (
                "git+https://github.com/cs01/nox.git@5ea70723e9e6",
                "git+https://github.com/cs01/nox.git@5ea70723e9e6",
                True,
            ),
            (
                "nox@git+https://github.com/cs01/nox.git@5ea70723e9e6",
                "nox@ git+https://github.com/cs01/nox.git@5ea70723e9e6",
                True,
            ),
            (
                "https://github.com/ambv/black/archive/18.9b0.zip",
                "https://github.com/ambv/black/archive/18.9b0.zip",
                True,
            ),
            (
                "black@https://github.com/ambv/black/archive/18.9b0.zip",
                "black@ https://github.com/ambv/black/archive/18.9b0.zip",
                True,
            ),
            (
                "black @ https://github.com/ambv/black/archive/18.9b0.zip",
                "black@ https://github.com/ambv/black/archive/18.9b0.zip",
                True,
            ),
            (
                "black[extra] @ https://github.com/ambv/black/archive/18.9b0.zip",
                "black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip",
                True,
            ),
            (
                'my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git ; python_version<"3.8"',
                "my-project[cli]@ git+ssh://git@bitbucket.org/my-company/myproject.git",
                True,
            ),
            ("path/doesnt/exist", "non-existent-path", False),
            (
                "https:/github.com/ambv/black/archive/18.9b0.zip",
                "URL-syntax-error-slash",
                False,
            ),
        ],
    )
    def test_parse_specifier_for_metadata(package_spec_in, package_or_url_correct, valid_spec, monkeypatch, root):
        monkeypatch.chdir(root)
        if valid_spec:
            package_or_url = parse_specifier_for_metadata(package_spec_in)
>           assert package_or_url == package_or_url_correct
E           AssertionError: assert 'my-project[c...myproject.git' == 'my-project[c...myproject.git'
E             
E             - my-project[cli]@ git+ssh://git@bitbucket.org/my-company/myproject.git
E             + my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git
E             ?                +

tests/test_package_specifier.py:118: AssertionError
----------------------------- Captured stderr call -----------------------------
pipx >(_parsed_package_to_package_or_url:119): ⚠️  Ignoring environment markers (python_version < "3.8") in package
    specification. Use pipx options to specify this type of information.
pipx >(_parsed_package_to_package_or_url:139): cleaned package spec: my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git
------------------------------ Captured log call -------------------------------
WARNING  pipx.package_specifier:package_specifier.py:119 ⚠️  Ignoring environment markers (python_version < "3.8") in package
    specification. Use pipx options to specify this type of information.
INFO     pipx.package_specifier:package_specifier.py:139 cleaned package spec: my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git
=========================== short test summary info ============================
SKIPPED [2] tests/test_interpreter.py:23: Looks for Python.exe
SKIPPED [2] tests/test_interpreter.py:41: Looks for Python.exe
SKIPPED [2] tests/test_interpreter.py:59: Looks for Python.exe
FAILED tests/test_package_specifier.py::test_fix_package_name[nox@https://github.com/ambv/black/archive/18.9b0.zip-black-black@ https://github.com/ambv/black/archive/18.9b0.zip] - AssertionError: assert 'black @ http...ve/18.9b0.zip' == 'black@ https...ve...
FAILED tests/test_package_specifier.py::test_fix_package_name[nox[extra]@https://github.com/ambv/black/archive/18.9b0.zip-black-black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip] - AssertionError: assert 'black[extra]...ve/18.9b0.zip' == 'black[extra]...ve...
FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[nox@git+https://github.com/cs01/nox.git@5ea70723e9e6-nox@ git+https://github.com/cs01/nox.git@5ea70723e9e6-True] - AssertionError: assert 'nox @ git+ht...@5ea70723e9e6' == 'nox@ git+htt...@5...
FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[black@https://github.com/ambv/black/archive/18.9b0.zip-black@ https://github.com/ambv/black/archive/18.9b0.zip-True] - AssertionError: assert 'black @ http...ve/18.9b0.zip' == 'black@ https...ve...
FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[black @ https://github.com/ambv/black/archive/18.9b0.zip-black@ https://github.com/ambv/black/archive/18.9b0.zip-True] - AssertionError: assert 'black @ http...ve/18.9b0.zip' == 'black@ https...ve...
FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[black[extra] @ https://github.com/ambv/black/archive/18.9b0.zip-black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip-True] - AssertionError: assert 'black[extra]...ve/18.9b0.zip' == 'black[extra]...ve...
FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git ; python_version<"3.8"-my-project[cli]@ git+ssh://git@bitbucket.org/my-company/myproject.git-True] - AssertionError: assert 'my-project[c...myproject.git' == 'my-project[c...my...
=========== 7 failed, 78 passed, 6 skipped, 265 deselected in 12.46s ===========
(END)
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - channels(flanitz): `"nixpkgs-24.05pre636060.a3f90277d366, nixos-22.11-22.11.4773.ea4c80b39be4, nixos-23.05-23.05.5184.946310306972"`
 - channels(root): `"nixos-22.11-22.11.1629.2f9fd351ec3"`
 - nixpkgs: `/nix/store/s1yq79iva27pz4bybf1qn19q4h5ym32b-nixpkgs-26.05-darwin/nixpkgs`

(but also seen on Linux x86_64

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563849

From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.diff-cover
Date: Wed, 21 Oct 2026 13:56:40 +0000
Message-ID: <576851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576851
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A python3Packages.diff-cover

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349565779

### Relevant log output
```console
============================= test session starts ==============================
platform linux -- Python 3.14.8, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/diff_cover-10.5.1
configfile: pyproject.toml
plugins: datadir-1.8.0, mock-3.15.1, typeguard-4.6.0
collected 391 items / 25 deselected / 366 selected                             

tests/test_clover_violations_reporter.py .                               [  0%]
tests/test_command_runner_missing_executable.py ......                   [  1%]
tests/test_config_parser.py ......................                       [  7%]
tests/test_diff_cover_main.py ..                                         [  8%]
tests/test_diff_cover_tool.py ..................                         [ 13%]
tests/test_diff_quality_main.py ...................                      [ 18%]
tests/test_diff_reporter.py .........................................    [ 29%]
tests/test_git_diff.py ...........                                       [ 32%]
tests/test_git_diff_file.py ....                                         [ 33%]
tests/test_git_path.py .....                                             [ 35%]
tests/test_integration.py ............................FF.FFFF........    [ 46%]
tests/test_java_violations_reporter.py ..............                    [ 50%]
tests/test_report_generator.py ........................................  [ 61%]
tests/test_snippets.py .........................                         [ 68%]
tests/test_util.py ......                                                [ 70%]
tests/test_violations_reporter.py ...................................... [ 80%]
.......................................................................  [100%]

=================================== FAILURES ===================================
_________ TestDiffQualityIntegration.test_added_file_pycodestyle_html __________

self = <tests.test_integration.TestDiffQualityIntegration object at 0x7ffff50c5a90>
runbin = <function TestDiffQualityIntegration.runbin.<locals>.<lambda> at 0x7ffff43c2da0>
patch_git_command = <tests.test_integration.patch_git_command.<locals>.Wrapper object at 0x7ffff4617380>

    def test_added_file_pycodestyle_html(self, runbin, patch_git_command):
        patch_git_command.set_stdout("git_diff_violations.txt")
        assert (
            runbin(
                [
                    "--format",
                    "html:dummy/diff_coverage.html",
                    "--violations=pycodestyle",
                ]
            )
            == 0
        )
>       compare_html("pycodestyle_violations_report.html", "dummy/diff_coverage.html")

/build/diff_cover-10.5.1/tests/test_integration.py:602: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

expected_html_path = 'pycodestyle_violations_report.html'
html_report_path = 'dummy/diff_coverage.html', clear_inline_css = True

    def compare_html(expected_html_path, html_report_path, clear_inline_css=True):
        expected_file = open(expected_html_path, encoding="utf-8")
        html_report = open(html_report_path, encoding="utf-8")
    
        with expected_file, html_report:
            # The CSS is provided by pygments and changes fairly often.
            # Im ok with simply saying "There was css"
            # Perhaps I will eat these words
            html = clean_html(html_report.read(), clear_inline_css)
            expected = clean_html(expected_file.read(), clear_inline_css)
>           assert expected == html
E           assert '<!DOCTYPE ht...ody>\n</html>' == '<!DOCTYPE ht...ody>\n</html>'
E             
E             Skipping 3372 identical leading characters in diff, use -v to show
E             - lass="sd">"""A less messy function"""</span>
E             + lass="sd">&quot;&quot;&quot;A less messy function&quot;&quot;&quot;</span>
E               <a id="violations_test_file.py-8" name="violations_test_file.py-8"></a>    <span class="k">for</span> <span class="n">char</span> <span class="ow">in</span> <span class="n">spongebob</span><span class="p">:</span>
E               <a id="violations_test_file.py-9" name="violations_test...
E             
E             ...Full output truncated (10 lines hidden), use '-vv' to show

/build/diff_cover-10.5.1/tests/test_integration.py:121: AssertionError
----------------------------- Captured stdout call -----------------------------
-------------
Diff Quality
Quality Report: pycodestyle
Diff: origin/main...HEAD, staged and unstaged changes
-------------
violations_test_file.py (66.7%):
violations_test_file.py:2: E225 missing whitespace around operator
violations_test_file.py:6: E302 expected 2 blank lines, found 0
violations_test_file.py:11: E225 missing whitespace around operator
-------------
Total:   9 lines
Violations: 3 lines
% Quality: 66%
-------------
_________________ TestDiffQualityIntegration.test_all_reports __________________

self = <tests.test_integration.TestDiffQualityIntegration object at 0x7ffff521f100>
runbin = <function TestDiffQualityIntegration.runbin.<locals>.<lambda> at 0x7ffff43c00f0>
patch_git_command = <tests.test_integration.patch_git_command.<locals>.Wrapper object at 0x7ffff4615d30>

    def test_all_reports(self, runbin, patch_git_command):
        patch_git_command.set_stdout("git_diff_violations.txt")
        assert (
            runbin(
                [
                    "--violations=pycodestyle",
                    "--format",
                    "html:dummy/diff_coverage.html,"
                    "json:dummy/diff_coverage.json,"
                    "markdown:dummy/diff_coverage.md",
                ]
            )
            == 0
        )
>       compare_html("pycodestyle_violations_report.html", "dummy/diff_coverage.html")

/build/diff_cover-10.5.1/tests/test_integration.py:618: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

expected_html_path = 'pycodestyle_violations_report.html'
html_report_path = 'dummy/diff_coverage.html', clear_inline_css = True

    def compare_html(expected_html_path, html_report_path, clear_inline_css=True):
        expected_file = open(expected_html_path, encoding="utf-8")
        html_report = open(html_report_path, encoding="utf-8")
    
        with expected_file, html_report:
            # The CSS is provided by pygments and changes fairly often.
            # Im ok with simply saying "There was css"
            # Perhaps I will eat these words
            html = clean_html(html_report.read(), clear_inline_css)
            expected = clean_html(expected_file.read(), clear_inline_css)
>           assert expected == html
E           assert '<!DOCTYPE ht...ody>\n</html>' == '<!DOCTYPE ht...ody>\n</html>'
E             
E             Skipping 3372 identical leading characters in diff, use -v to show
E             - lass="sd">"""A less messy function"""</span>
E             + lass="sd">&quot;&quot;&quot;A less messy function&quot;&quot;&quot;</span>
E               <a id="violations_test_file.py-8" name="violations_test_file.py-8"></a>    <span class="k">for</span> <span class="n">char</span> <span class="ow">in</span> <span class="n">spongebob</span><span class="p">:</span>
E               <a id="violations_test_file.py-9" name="violations_test...
E             
E             ...Full output truncated (10 lines hidden), use '-vv' to show

/build/diff_cover-10.5.1/tests/test_integration.py:121: AssertionError
----------------------------- Captured stdout call -----------------------------
-------------
Diff Quality
Quality Report: pycodestyle
Diff: origin/main...HEAD, staged and unstaged changes
-------------
violations_test_file.py (66.7%):
violations_test_file.py:2: E225 missing whitespace around operator
violations_test_file.py:6: E302 expected 2 blank lines, found 0
violations_test_file.py:11: E225 missing whitespace around operator
-------------
Total:   9 lines
Violations: 3 lines
% Quality: 66%
-------------
___________ TestDiffQualityIntegration.test_added_file_pyflakes_html ___________

self = <tests.test_integration.TestDiffQualityIntegration object at 0x7ffff5217e30>
runbin = <function TestDiffQualityIntegration.runbin.<locals>.<lambda> at 0x7ffff42696f0>
patch_git_command = <tests.test_integration.patch_git_command.<locals>.Wrapper object at 0x7ffff4f1cc20>

    def test_added_file_pyflakes_html(self, runbin, patch_git_command):
        patch_git_command.set_stdout("git_diff_violations.txt")
        assert (
            runbin(
                ["--violations=pyflakes", "--format", "html:dummy/diff_coverage.html"]
            )
            == 0
        )
>       compare_html("pyflakes_violations_report.html", "dummy/diff_coverage.html")

/build/diff_cover-10.5.1/tests/test_integration.py:648: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

expected_html_path = 'pyflakes_violations_report.html'
html_report_path = 'dummy/diff_coverage.html', clear_inline_css = True

    def compare_html(expected_html_path, html_report_path, clear_inline_css=True):
        expected_file = open(expected_html_path, encoding="utf-8")
        html_report = open(html_report_path, encoding="utf-8")
    
        with expected_file, html_report:
            # The CSS is provided by pygments and changes fairly often.
            # Im ok with simply saying "There was css"
            # Perhaps I will eat these words
            html = clean_html(html_report.read(), clear_inline_css)
            expected = clean_html(expected_file.read(), clear_inline_css)
>           assert expected == html
E           assert '<!DOCTYPE ht...ody>\n</html>' == '<!DOCTYPE ht...ody>\n</html>'
E             
E             Skipping 1654 identical leading characters in diff, use -v to show
E             - lass="sd">"""A less messy function"""</span>
E             + lass="sd">&quot;&quot;&quot;A less messy function&quot;&quot;&quot;</span>
E               <a id="violations_test_file.py-8" name="violations_test_file.py-8"></a>    <span class="k">for</span> <span class="n">char</span> <span class="ow">in</span> <span class="n">spongebob</span><span class="p">:</span>
E               <a id="violations_test_file.py-9" name="violations_test...
E             
E             ...Full output truncated (10 lines hidden), use '-vv' to show

/build/diff_cover-10.5.1/tests/test_integration.py:121: AssertionError
----------------------------- Captured stdout call -----------------------------
-------------
Diff Quality
Quality Report: pyflakes
Diff: origin/main...HEAD, staged and unstaged changes
-------------
violations_test_file.py (88.9%):
violations_test_file.py:11: local variable 'unused' is assigned to but never used
-------------
Total:   9 lines
Violations: 1 line
% Quality: 88%
-------------
____________ TestDiffQualityIntegration.test_added_file_pylint_html ____________

self = <tests.test_integration.TestDiffQualityIntegration object at 0x7ffff4f71480>
runbin = <function TestDiffQualityIntegration.runbin.<locals>.<lambda> at 0x7ffff4269170>
patch_git_command = <tests.test_integration.patch_git_command.<locals>.Wrapper object at 0x7ffff4f1fe00>

    def test_added_file_pylint_html(self, runbin, patch_git_command):
        patch_git_command.set_stdout("git_diff_violations.txt")
        assert (
            runbin(["--violations=pylint", "--format", "html:dummy/diff_coverage.html"])
            == 0
        )
>       compare_html("pylint_violations_report.html", "dummy/diff_coverage.html")

/build/diff_cover-10.5.1/tests/test_integration.py:656: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

expected_html_path = 'pylint_violations_report.html'
html_report_path = 'dummy/diff_coverage.html', clear_inline_css = True

    def compare_html(expected_html_path, html_report_path, clear_inline_css=True):
        expected_file = open(expected_html_path, encoding="utf-8")
        html_report = open(html_report_path, encoding="utf-8")
    
        with expected_file, html_report:
            # The CSS is provided by pygments and changes fairly often.
            # Im ok with simply saying "There was css"
            # Perhaps I will eat these words
            html = clean_html(html_report.read(), clear_inline_css)
            expected = clean_html(expected_file.read(), clear_inline_css)
>           assert expected == html
E           assert '<!DOCTYPE ht...ody>\n</html>' == '<!DOCTYPE ht...ody>\n</html>'
E             
E             Skipping 3315 identical leading characters in diff, use -v to show
E             - lass="sd">"""A less messy function"""</span>
E             + lass="sd">&quot;&quot;&quot;A less messy function&quot;&quot;&quot;</span>
E               <a id="violations_test_file.py-8" name="violations_test_file.py-8"></a>    <span class="k">for</span> <span class="n">char</span> <span class="ow">in</span> <span class="n">spongebob</span><span class="p">:</span>
E               <a id="violations_test_file.py-9" name="violations_test...
E             
E             ...Full output truncated (10 lines hidden), use '-vv' to show

/build/diff_cover-10.5.1/tests/test_integration.py:121: AssertionError
----------------------------- Captured stdout call -----------------------------
-------------
Diff Quality
Quality Report: pylint
Diff: origin/main...HEAD, staged and unstaged changes
-------------
violations_test_file.py (77.8%):
violations_test_file.py:1: C0114: (missing-module-docstring), : Missing module docstring
violations_test_file.py:1: C0116: (missing-function-docstring), func_1: Missing function or method docstring
violations_test_file.py:11: W0612: (unused-variable), func_2: Unused variable 'unused'
-------------
Total:   9 lines
Violations: 2 lines
% Quality: 77%
-------------
_______________ TestDiffQualityIntegration.test_fail_under_html ________________

self = <tests.test_integration.TestDiffQualityIntegration object at 0x7ffff4f71590>
runbin = <function TestDiffQualityIntegration.runbin.<locals>.<lambda> at 0x7ffff426a8d0>
patch_git_command = <tests.test_integration.patch_git_command.<locals>.Wrapper object at 0x7ffff4f1d400>

    def test_fail_under_html(self, runbin, patch_git_command):
        patch_git_command.set_stdout("git_diff_violations.txt")
        assert (
            runbin(
                [
                    "--violations=pylint",
                    "--fail-under=80",
                    "--format",
                    "html:dummy/diff_coverage.html",
                ]
            )
            == 1
        )
>       compare_html("pylint_violations_report.html", "dummy/diff_coverage.html")

/build/diff_cover-10.5.1/tests/test_integration.py:671: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

expected_html_path = 'pylint_violations_report.html'
html_report_path = 'dummy/diff_coverage.html', clear_inline_css = True

    def compare_html(expected_html_path, html_report_path, clear_inline_css=True):
        expected_file = open(expected_html_path, encoding="utf-8")
        html_report = open(html_report_path, encoding="utf-8")
    
        with expected_file, html_report:
            # The CSS is provided by pygments and changes fairly often.
            # Im ok with simply saying "There was css"
            # Perhaps I will eat these words
            html = clean_html(html_report.read(), clear_inline_css)
            expected = clean_html(expected_file.read(), clear_inline_css)
>           assert expected == html
E           assert '<!DOCTYPE ht...ody>\n</html>' == '<!DOCTYPE ht...ody>\n</html>'
E             
E             Skipping 3315 identical leading characters in diff, use -v to show
E             - lass="sd">"""A less messy function"""</span>
E             + lass="sd">&quot;&quot;&quot;A less messy function&quot;&quot;&quot;</span>
E               <a id="violations_test_file.py-8" name="violations_test_file.py-8"></a>    <span class="k">for</span> <span class="n">char</span> <span class="ow">in</span> <span class="n">spongebob</span><span class="p">:</span>
E               <a id="violations_test_file.py-9" name="violations_test...
E             
E             ...Full output truncated (10 lines hidden), use '-vv' to show

/build/diff_cover-10.5.1/tests/test_integration.py:121: AssertionError
----------------------------- Captured stdout call -----------------------------
-------------
Diff Quality
Quality Report: pylint
Diff: origin/main...HEAD, staged and unstaged changes
-------------
violations_test_file.py (77.8%):
violations_test_file.py:1: C0114: (missing-module-docstring), : Missing module docstring
violations_test_file.py:1: C0116: (missing-function-docstring), func_1: Missing function or method docstring
violations_test_file.py:11: W0612: (unused-variable), func_2: Unused variable 'unused'
-------------
Total:   9 lines
Violations: 2 lines
% Quality: 77%
-------------
------------------------------ Captured log call -------------------------------
ERROR    diff_cover.diff_quality_tool:diff_quality_tool.py:421 Failure. Quality is below 80.
_____________ TestDiffQualityIntegration.test_fail_under_pass_html _____________

self = <tests.test_integration.TestDiffQualityIntegration object at 0x7ffff4dc6050>
runbin = <function TestDiffQualityIntegration.runbin.<locals>.<lambda> at 0x7ffff426b530>
patch_git_command = <tests.test_integration.patch_git_command.<locals>.Wrapper object at 0x7ffff4f1c6e0>

    def test_fail_under_pass_html(self, runbin, patch_git_command):
        patch_git_command.set_stdout("git_diff_violations.txt")
        assert (
            runbin(
                [
                    "--violations=pylint",
                    "--fail-under=40",
                    "--format",
                    "html:dummy/diff_coverage.html",
                ]
            )
            == 0
        )
>       compare_html("pylint_violations_report.html", "dummy/diff_coverage.html")

/build/diff_cover-10.5.1/tests/test_integration.py:686: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

expected_html_path = 'pylint_violations_report.html'
html_report_path = 'dummy/diff_coverage.html', clear_inline_css = True

    def compare_html(expected_html_path, html_report_path, clear_inline_css=True):
        expected_file = open(expected_html_path, encoding="utf-8")
        html_report = open(html_report_path, encoding="utf-8")
    
        with expected_file, html_report:
            # The CSS is provided by pygments and changes fairly often.
            # Im ok with simply saying "There was css"
            # Perhaps I will eat these words
            html = clean_html(html_report.read(), clear_inline_css)
            expected = clean_html(expected_file.read(), clear_inline_css)
>           assert expected == html
E           assert '<!DOCTYPE ht...ody>\n</html>' == '<!DOCTYPE ht...ody>\n</html>'
E             
E             Skipping 3315 identical leading characters in diff, use -v to show
E             - lass="sd">"""A less messy function"""</span>
E             + lass="sd">&quot;&quot;&quot;A less messy function&quot;&quot;&quot;</span>
E               <a id="violations_test_file.py-8" name="violations_test_file.py-8"></a>    <span class="k">for</span> <span class="n">char</span> <span class="ow">in</span> <span class="n">spongebob</span><span class="p">:</span>
E               <a id="violations_test_file.py-9" name="violations_test...
E             
E             ...Full output truncated (10 lines hidden), use '-vv' to show

/build/diff_cover-10.5.1/tests/test_integration.py:121: AssertionError
----------------------------- Captured stdout call -----------------------------
-------------
Diff Quality
Quality Report: pylint
Diff: origin/main...HEAD, staged and unstaged changes
-------------
violations_test_file.py (77.8%):
violations_test_file.py:1: C0114: (missing-module-docstring), : Missing module docstring
violations_test_file.py:1: C0116: (missing-function-docstring), func_1: Missing function or method docstring
violations_test_file.py:11: W0612: (unused-variable), func_2: Unused variable 'unused'
-------------
Total:   9 lines
Violations: 2 lines
% Quality: 77%
-------------
=========================== short test summary info ============================
FAILED tests/test_integration.py::TestDiffQualityIntegration::test_added_file_pycodestyle_html - assert '<!DOCTYPE ht...ody>\n</html>' == '<!DOCTYPE ht...ody>\n</html>'
FAILED tests/test_integration.py::TestDiffQualityIntegration::test_all_reports - assert '<!DOCTYPE ht...ody>\n</html>' == '<!DOCTYPE ht...ody>\n</html>'
FAILED tests/test_integration.py::TestDiffQualityIntegration::test_added_file_pyflakes_html - assert '<!DOCTYPE ht...ody>\n</html>' == '<!DOCTYPE ht...ody>\n</html>'
FAILED tests/test_integration.py::TestDiffQualityIntegration::test_added_file_pylint_html - assert '<!DOCTYPE ht...ody>\n</html>' == '<!DOCTYPE ht...ody>\n</html>'
FAILED tests/test_integration.py::TestDiffQualityIntegration::test_fail_under_html - assert '<!DOCTYPE ht...ody>\n</html>' == '<!DOCTYPE ht...ody>\n</html>'
FAILED tests/test_integration.py::TestDiffQualityIntegration::test_fail_under_pass_html - assert '<!DOCTYPE ht...ody>\n</html>' == '<!DOCTYPE ht...ody>\n</html>'
================= 6 failed, 360 passed, 25 deselected in 8.53s =================
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.9, NixOS, 26.11 (Zokor), 26.11.20261015.fe13242`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/taranarmo/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/taranarmo/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/taranarmo/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/taranarmo/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/kifn6scbsbsa88p44mf49hxx3mkrd38x-lix-2.95.4/share`
 - nixpkgs: `/nix/store/2g1ydkkflg5kl8hb1f8js0s0p9v4gl53-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/576851

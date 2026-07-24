From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: 8.3.3 -> 8.4.2
Date: Fri, 24 Jul 2026 18:05:04 +0000
Message-ID: <544890.r4775614447@nixpkgs.nixlore.dev>
In-Reply-To: <544890@nixpkgs.nixlore.dev>
References: <544890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544890#pullrequestreview-4775614447
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some reverse dependencies in `passthru.tests` are failing:

```
       > =========================== short test summary info ============================
       > FAILED tests/test_suggest_commands.py::test_typo_suggestion_disabled - AssertionError: assert 'Did you mean' not in 'Usage: root...─────────╯\n'
       > FAILED tests/test_tutorial/test_commands/test_callback/test_tutorial001.py::test_wrong_verbose - assert 'No such option: --verbose' in "Usage: root delete [OPTIONS] USERNAM...
       > FAILED tests/test_tutorial/test_parameter_types/test_bool/test_tutorial002.py::test_invalid_no_accept[tutorial002_py310] - assert 'No such option: --no-accept' in "Usage: main [OPTIONS]\nTry 'main -...
       > FAILED tests/test_tutorial/test_parameter_types/test_bool/test_tutorial002.py::test_invalid_no_accept[tutorial002_an_py310] - assert 'No such option: --no-accept' in "Usage: main [OPTIONS]\nTry 'main -...
       > FAILED tests/test_tutorial/test_parameter_types/test_bool/test_tutorial001.py::test_invalid_no_force[tutorial001_py310] - assert 'No such option: --no-force' in "Usage: main [OPTIONS]\nTry 'main --...
       > FAILED tests/test_tutorial/test_parameter_types/test_bool/test_tutorial001.py::test_invalid_no_force[tutorial001_an_py310] - assert 'No such option: --no-force' in "Usage: main [OPTIONS]\nTry 'main --...
       > ============ 6 failed, 1150 passed, 7 skipped, 2 xfailed in 20.47s =============
       For full logs, run:
         nix log /nix/store/30jrsq0zvq9w114wcacw86iqm4hgl365-python3.14-typer-0.25.1.drv
```

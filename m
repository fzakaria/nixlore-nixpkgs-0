From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix python installation in sandbox
Date: Tue, 27 Jan 2026 07:29:30 +0000
Message-ID: <483150.c3803557853@nixpkgs.nixlore.dev>
In-Reply-To: <483150@nixpkgs.nixlore.dev>
References: <483150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483150#issuecomment-3803557853
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `x86_64-linux`
> ❌ 1 package failed to build:
>
>     * python314Packages.ortools (python314Packages.ortools.python)

@andersk: This and from https://github.com/google/or-tools/releases/tag/v9.15: ```Add Python 3.14 support.```.
I'm running ```nix review``` locally right now to find the root cause but since upstream doesn't support it I see no good reason to waste my time here.
```
Aktualisiere Dateien: 100% (50864/50864), fertig.
HEAD ist jetzt bei decb362f128c Merge f044f1e767183276779eb93e7bfd842465a10bf2 into aa17b8511ec71f5a520f07aef1ddbb7a40f6f7ab
warning: ignoring the client-specified setting 'system', because it is a restricted setting and you are not a trusted user
$ nix build --file /nix/store/34jyz4rvnc0z1h7q7ydwcc5k3wywwngd-nixpkgs-review-3.6.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/gonsolo/.cache/nixpkgs-review/pr-483150-17/nixpkgs nixpkgs-overlays=/tmp/tmpshtxy2fm' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/gonsolo/.cache/nixpkgs-review/pr-483150-17/nixpkgs --argstr nixpkgs-config-path /tmp/tmp23lzb7ur.nix --argstr attrs-path /home/gonsolo/.cache/nixpkgs-review/pr-483150-17/attrs.nix
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
error: Cannot build '/nix/store/2z1rhq44066zvm4q7yqv11m0n73ggdiw-python3.14-pybind11-2.13.6.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/sbk7mr7yhg1nwcmn05m2140j2b99dzwz-python3.14-pybind11-2.13.6
         /nix/store/yib00ld54dfgfnp6ygns6cw7j4jc14ya-python3.14-pybind11-2.13.6-dist
       Last 25 log lines:
       > tests/test_type_caster_std_function_specializations.py .                 [ 97%]
       > tests/test_union.py .                                                    [ 97%]
       > tests/test_unnamed_namespace_a.py ....                                   [ 98%]
       > tests/test_unnamed_namespace_b.py .                                      [ 98%]
       > tests/test_vector_unique_ptr_member.py ....                              [ 98%]
       > tests/test_virtual_functions.py ..........                               [100%]
       >
       > =================================== FAILURES ===================================
       > ________________________ test_return_set_of_unhashable _________________________
       >
       >     def test_return_set_of_unhashable():
       >         with pytest.raises(TypeError) as excinfo:
       >             m.get_unhashable_HashMe_set()
       > >       assert str(excinfo.value.__cause__).startswith("unhashable type:")
       > E       assert False
       > E        +  where False = <built-in method startswith of str object at 0x7fff29a7fe70>('unhashable type:')
       > E        +    where <built-in method startswith of str object at 0x7fff29a7fe70> = "cannot use 'pybind11_tests.operators.HashMe' as a set element (unhashable type: 'pybind11_tests.operators.HashMe')".startswith
       > E        +      where "cannot use 'pybind11_tests.operators.HashMe' as a set element (unhashable type: 'pybind11_tests.operators.HashMe')" = str(TypeError("cannot use 'pybind11_tests.operators.HashMe' as a set element (unhashable type: 'pybind11_tests.operators.HashMe')"))
       > E        +        where TypeError("cannot use 'pybind11_tests.operators.HashMe' as a set element (unhashable type: 'pybind11_tests.operators.HashMe')") = TypeError('Unable to convert function return value to a Python type! The signature was\n\t() -> set[pybind11_tests.operators.HashMe]').__cause__
       > E        +          where TypeError('Unable to convert function return value to a Python type! The signature was\n\t() -> set[pybind11_tests.operators.HashMe]') = <ExceptionInfo TypeError('Unable to convert function return value to a Python type! The signature was\n\t() -> set[pybind11_tests.operators.HashMe]') tblen=1>.value
       >
       > tests/test_operator_overloading.py:153: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/test_operator_overloading.py::test_return_set_of_unhashable - assert False
       > ================== 1 failed, 884 passed, 15 skipped in 29.82s ==================
       For full logs, run:
         nix log /nix/store/2z1rhq44066zvm4q7yqv11m0n73ggdiw-python3.14-pybind11-2.13.6.drv
error: Cannot build '/nix/store/dqsghc9ksx0yys0mf54pq5qszmsrnh44-python3.14-pybind11-abseil-202402.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jp2yn8d9li83q0fjwzp0c541qwd5pf4p-python3.14-pybind11-abseil-202402.0
error: Cannot build '/nix/store/b9v6arif02r3svm0krsafkcj6a9rcmr7-python3.14-pybind11-protobuf-0-unstable-2025-10-29.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4pgfimyyr97zwav9k58ivfhfl78khyby-python3.14-pybind11-protobuf-0-unstable-2025-10-29
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/q27di91gmv11kflp4spgg621f989k0k2-or-tools-9.14.drv'.
       Reason: 3 dependencies failed.
       Output paths:
         /nix/store/alg15xqib1p1r17hsn6mnny4d0708vyr-or-tools-9.14-python
         /nix/store/vvdqhda69gk2js6msrwnz79rd6dgdwkr-or-tools-9.14
error: Build failed due to failed dependency
```
So version 2.13 of pybind11 is not ready for Python 3.14. My suggestion: Fix or-tools to use a newer pybind11, then update to 9.15,  and until then disable python 3.14!
Also:
https://github.com/pybind/pybind11/releases/tag/v3.0.0 (Release 3.0.0 of pybind11 supports Python 3.14)
https://github.com/google/or-tools/releases/tag/v9.15 (9.15 adds support for Python 3.14)

From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] speechrecognition: disable test_openai
Date: Mon, 09 Nov 2026 00:28:33 +0000
Message-ID: <585193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585193
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes this build error with `python3Packages.markitdown`:
```
 nix build .#python3Packages.markitdown
error: Cannot build '/nix/store/agczf85x9l4ffdmksym3c0wh7max5z0c-python3.14-speechrecognition-3.17.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/9alb310abima0yaz9anxzb7vlyiym5x0-python3.14-speechrecognition-3.17.0
         /nix/store/l8f5dlbnqrwc8amplpqbq859mb6jml6x-python3.14-speechrecognition-3.17.0-dist
       Last 25 log lines:
       >                 if remaining_retries > 0:
       >                     self._sleep_for_retry(
       >                         retries_taken=retries_taken,
       >                         max_retries=max_retries,
       >                         options=input_options,
       >                         response=None,
       >                     )
       >                     continue
       >     
       >                 log.debug("Raising connection error")
       > >               raise APIConnectionError(request=request) from err
       > E               openai.APIConnectionError: Connection error.
       >
       > /nix/store/g5mrx28a83raz0jm65c8akfclnls7vm9-python3.14-openai-3.14.1/lib/python3.14/site-packages/openai/_base_client.py:1121: APIConnectionError
       > =============================== warnings summary ===============================
       > speech_recognition/__init__.py:7
       >   /build/source/speech_recognition/__init__.py:7: DeprecationWarning: aifc was removed in Python 3.13. Please be aware that you are currently NOT using standard 'aifc', but instead a separately installed 'standard-aifc'.
       >     import aifc
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/recognizers/whisper_api/test_openai.py::test_transcribe_with_openai_whisper - openai.APIConnectionError: Connection error.
       > FAILED tests/recognizers/whisper_api/test_openai.py::test_transcribe_with_specified_language - openai.APIConnectionError: Connection error.
       > FAILED tests/recognizers/whisper_api/test_openai.py::test_transcribe_with_specified_prompt - openai.APIConnectionError: Connection error.
       > ====== 3 failed, 41 passed, 21 skipped, 1 deselected, 1 warning in 7.75s =======
       For full logs, run:
         nix log /nix/store/agczf85x9l4ffdmksym3c0wh7max5z0c-python3.14-speechrecognition-3.17.0.drv
error: Cannot build '/nix/store/gcq7lsb2c38hxk97xd75wa867jc51493-python3.14-markitdown-0.1.8.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c42858x8lrxg6hv12j7lbi4c21c6rnq0-python3.14-markitdown-0.1.8-dist
         /nix/store/iq870yavbc6ra9ci7pmr017dwrzjsh3r-python3.14-markitdown-0.1.8
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585193
base-commit: 8c0ed636e483aebb46d766cd0f3632629082e23c

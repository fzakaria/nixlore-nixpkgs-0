From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.curl-cffi: 0.15.0 -> 0.16.0; yt-dlp 2026.07.04 -> 2026.07.04-unstable-2026-08-19
Date: Wed, 19 Aug 2026 18:15:57 +0000
Message-ID: <554395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554395
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/lexiforest/curl_cffi/releases/tag/v0.16.0

Updated yt-dlp to the HEAD of master as of now-ish to prevent breakage by curl_cffi which has support in master but not in a released version yet.

follow-up to #554405 which just skips the failing tests

Because there are a lot of rebuilds in linux, I rebased this off of staging and targeted the build there.

Broken currently in master, tests fail, updating package succeeded. That was as far as I investigated.
```
...snip
       >   /nix/store/rcdaipv92nqwipc0k7bv5sr3wki3y5wn-python3.14-curl-cffi-0.15.0/lib/python3.14/site-packages/curl_cffi/requests/session.py:631: CurlCffiWarning: Creating fresh curl handle in different thread.
       >     c = self.curl
       >
       > tests/unittest/test_requests.py::test_verify_false_skips_cainfo
       >   /nix/store/rcdaipv92nqwipc0k7bv5sr3wki3y5wn-python3.14-curl-cffi-0.15.0/lib/python3.14/site-packages/curl_cffi/requests/session.py:515: CurlCffiWarning: Creating fresh curl handle in different thread.
       >     self.curl.close()
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/unittest/test_async_session.py::test_verify - AssertionError: Regex pattern did not match.
       >   Expected regex: 'SSL certificate problem'
       >   Actual message: "Failed to perform, curl: (60) SSL: no alternative certificate subject name matches target ipv4 address '127.0.0.1'. See https://curl.se/libcurl/c/libcurl-errors.html first for more details."
       > FAILED tests/unittest/test_curl.py::test_verify - AssertionError: Regex pattern did not match.
       >   Expected regex: 'SSL certificate problem'
       >   Actual message: "Failed to perform, curl: (60) SSL: no alternative certificate subject name matches target ipv4 address '127.0.0.1'. See https://curl.se/libcurl/c/libcurl-errors.html first for more details."
       > FAILED tests/unittest/test_requests.py::test_verify - AssertionError: Regex pattern did not match.
       >   Expected regex: 'SSL certificate problem'
       >   Actual message: "Failed to perform, curl: (60) SSL: no alternative certificate subject name matches target ipv4 address '127.0.0.1'. See https://curl.se/libcurl/c/libcurl-errors.html first for more details."
       > FAILED tests/unittest/test_requests.py::test_delete_cookies - AssertionError: assert not 'bar'
       >  +  where 'bar' = get('foo')
       >  +    where get = <Cookies[<Cookie foo=bar for 127.0.0.1 />]>.get
       >  +      where <Cookies[<Cookie foo=bar for 127.0.0.1 />]> = <curl_cffi.requests.session.Session object at 0x7ffff0d6c910>.cookies
       > ==== 4 failed, 367 passed, 22 skipped, 24 deselected, 2 warnings in 25.65s =====
       > INFO - 2026-08-19 17:53:14,614 - websockets.server - server - server closed
       > Hello, world!Hello, world!Hello, world!Hello, world!Redirecting...Hello, world!Hello, world!Hello, world!Hello, world!Hello, world!Hello, world!Hello, world!Hello, world!
       For full logs, run:
         nix log /nix/store/n3p7k9k0d8dpqry7zjjvhqd9k52xxfq9-python3.14-curl-cffi-0.15.0.drv
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554395
base-commit: 5ff15f35e3a56d5048d3f54b5516fbb6060ec2de

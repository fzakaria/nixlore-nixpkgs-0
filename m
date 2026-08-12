From: "andreaswolf" <andreaswolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.courlan
Date: Wed, 12 Aug 2026 09:06:46 +0000
Message-ID: <551795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551795
X-GitHub-Login: andreaswolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

I tried building a custom package for OpenKB and stumbled upon this error. This used to work around July 1st, so I suspect this is really 100% the same error that Hydra is reporting since July 17th.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/341013051

### Relevant log output
```console
Check whether the following modules can be imported: courlan
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_urlcheck\)
============================= test session starts ==============================
platform linux -- Python 3.14.6, pytest-9.0.3, pluggy-1.6.0
rootdir: /build/courlan-1.3.2
configfile: pyproject.toml
testpaths: tests/*test*.py
collected 27 items / 2 deselected / 25 selected                                

tests/unit_tests.py ....................                                 [ 80%]
tests/urlstore_tests.py ...F.                                            [100%]

=================================== FAILURES ===================================
________________________________ test_from_html ________________________________

    def test_from_html():
        "Test link extraction procedures."
        url_store = UrlStore()
        url_store.trailing_slash = False
        base_url = "https://example.org"
        htmlstring = '<html><body><a href="https://example.com/page1"/><a href="https://example.org/page1/"/><a href="https://test.org/page1"/></body></html>'
        # 1 internal link in total
        url_store.add_from_html(htmlstring, base_url)
        rules = pickle.loads(
            b"\x80\x03curllib.robotparser\nRobotFileParser\nq\x00)\x81q\x01}q\x02(X\x07\x00\x00\x00entriesq\x03]q\x04X\r\x00\x00\x00default_entryq\x05NX\x0c\x00\x00\x00disallow_allq\x06\x89X\t\x00\x00\x00allow_allq\x07\x89X\x03\x00\x00\x00urlq\x08X\x1f\x00\x00\x00https://sitemaps.org/robots.txtq\tX\x04\x00\x00\x00hostq\nX\x0c\x00\x00\x00sitemaps.orgq\x0bX\x04\x00\x00\x00pathq\x0cX\x0b\x00\x00\x00/robots.txtq\rX\x0c\x00\x00\x00last_checkedq\x0eGA\xd8\x87\xf5\xdc\xab\xd5\x00ub."
        )
        url_store.store_rules("https://example.org", rules)
        assert len(url_store.find_known_urls(base_url)) == 1
        assert len(url_store.find_unvisited_urls(base_url)) == 1
        # same with content already seen
>       url_store.add_from_html(htmlstring, base_url)

tests/urlstore_tests.py:414: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
courlan/urlstore.py:313: in add_from_html
    links, links_priority = filter_links(
courlan/core.py:259: in filter_links
    rules is not None and not rules.can_fetch("*", link)
                              ^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/qq2rhm286i0blg066vs10d08h7ksj1kh-python3-3.14.6/lib/python3.14/urllib/robotparser.py:189: in can_fetch
    entry = self._find_entry(useragent)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <urllib.robotparser.RobotFileParser object at 0x7ffff4c8f750>
useragent = '*'

    def _find_entry(self, useragent):
>       entry = self.groups.get(useragent.lower())
                ^^^^^^^^^^^
E       AttributeError: 'RobotFileParser' object has no attribute 'groups'

/nix/store/qq2rhm286i0blg066vs10d08h7ksj1kh-python3-3.14.6/lib/python3.14/urllib/robotparser.py:159: AttributeError
=============================== warnings summary ===============================
tests/unit_tests.py::test_urlutils
  /nix/store/2acbr5rgrrf8ycaan7vpffrsrka05bjd-python3.14-tld-0.13.2/lib/python3.14/site-packages/tld/utils.py:209: DeprecationWarning: codecs.open() is deprecated. Use open() instead.
    local_file = codecs_open(local_path, "r", encoding="utf8")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/urlstore_tests.py::test_from_html - AttributeError: 'RobotFileParser' object has no attribute 'groups'
============ 1 failed, 24 passed, 2 deselected, 1 warning in 3.27s =============
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0-28-generic, Ubuntu, 26.04 LTS (Resolute Raccoon), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixpkgs"`
 - channels(aw): `"home-manager, nixgl, nixos-23.05, nixpkgs"`
 - nixpkgs: `/nix/store/b0l3b80vwcll1iscnx7f1grribwd1519-source`

(I'm honestly confused by "nixos-23.05", but I guess it's unrelated to the error…)

### Notify maintainers

@jokatzke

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
GitHub: https://github.com/NixOS/nixpkgs/issues/551795

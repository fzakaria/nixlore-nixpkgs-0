From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python313: 3.13.9 -> 3.13.10; python314: 3.14.0 -> 3.14.1
Date: Mon, 15 Dec 2025 20:04:57 +0000
Message-ID: <467410.c3657377713@nixpkgs.nixlore.dev>
In-Reply-To: <467410@nixpkgs.nixlore.dev>
References: <467410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467410#issuecomment-3657377713
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 367dac5dcf1d92186be6a3d4d430be5a29194224 `python313: 3.13.9 -> 3.13.10` broke `python3Packages.beautifulsoup4` in `staging` as:
```
$ nix build --no-link -f. python3Packages.beautifulsoup4 -L
...
python3.13-beautifulsoup4> ........................................................................ [ 94%]
python3.13-beautifulsoup4> ............................................                             [100%]
python3.13-beautifulsoup4>
python3.13-beautifulsoup4> =================================== FAILURES ===================================
python3.13-beautifulsoup4> _ TestFuzz.test_deeply_nested_document_without_css[clusterfuzz-testcase-minimized-bs4_fuzzer-5984173902397440
python3.13-beautifulsoup4>
python3.13-beautifulsoup4> self = <bs4.tests.test_fuzz.TestFuzz object at 0x7ffff4ecf820>
python3.13-beautifulsoup4> filename = 'clusterfuzz-testcase-minimized-bs4_fuzzer-5984173902397440'
python3.13-beautifulsoup4>
python3.13-beautifulsoup4>     @pytest.mark.parametrize(
python3.13-beautifulsoup4>         "filename",
python3.13-beautifulsoup4>         [
python3.13-beautifulsoup4>             "clusterfuzz-testcase-minimized-bs4_fuzzer-5984173902397440",
python3.13-beautifulsoup4>             "clusterfuzz-testcase-minimized-bs4_fuzzer-5167584867909632",
python3.13-beautifulsoup4>             "clusterfuzz-testcase-minimized-bs4_fuzzer-6124268085182464",
python3.13-beautifulsoup4>             "clusterfuzz-testcase-minimized-bs4_fuzzer-6450958476902400",
python3.13-beautifulsoup4>         ],
python3.13-beautifulsoup4>     )
python3.13-beautifulsoup4>     def test_deeply_nested_document_without_css(self, filename):
python3.13-beautifulsoup4>         # Parsing the document and encoding it back to a string is
python3.13-beautifulsoup4>         # sufficient to demonstrate that the overflow problem has
python3.13-beautifulsoup4>         # been fixed.
python3.13-beautifulsoup4>         markup = self.__markup(filename)
python3.13-beautifulsoup4> >       BeautifulSoup(markup, "html.parser").encode()
python3.13-beautifulsoup4>         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.13-beautifulsoup4>
python3.13-beautifulsoup4> bs4/tests/test_fuzz.py:105:
python3.13-beautifulsoup4> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.13-beautifulsoup4> bs4/__init__.py:473: in __init__
python3.13-beautifulsoup4>     self._feed()
python3.13-beautifulsoup4> bs4/__init__.py:658: in _feed
python3.13-beautifulsoup4>     self.builder.feed(self.markup)
python3.13-beautifulsoup4> bs4/builder/_htmlparser.py:468: in feed
python3.13-beautifulsoup4>     parser.close()
python3.13-beautifulsoup4> /nix/store/jd892nq0pkyngsq3rcm3f0cig3ncx7qf-python3-3.13.11/lib/python3.13/html/parser.py:173: in close
python3.13-beautifulsoup4>     self.goahead(1)
python3.13-beautifulsoup4> /nix/store/jd892nq0pkyngsq3rcm3f0cig3ncx7qf-python3-3.13.11/lib/python3.13/html/parser.py:311: in goahead
python3.13-beautifulsoup4>     self.handle_charref(rawdata[i+2:])
python3.13-beautifulsoup4> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.13-beautifulsoup4>
python3.13-beautifulsoup4> self = <bs4.builder._htmlparser.BeautifulSoupHTMLParser object at 0x7ffff4b4f150>
python3.13-beautifulsoup4> name = '2fontipt><!--</script><scriĐpt><┘┘┘┘╚┘┘┘┘┘┘┘pt><script<>!--</script6<\xa0<head/┬Xpe" charse/┬\x00ript
python3.13-beautifulsoup4>
python3.13-beautifulsoup4>     def handle_charref(self, name: str) -> None:
python3.13-beautifulsoup4>         """Handle a numeric character reference by converting it to the
python3.13-beautifulsoup4>         corresponding Unicode character and treating it as textual
python3.13-beautifulsoup4>         data.
python3.13-beautifulsoup4>
python3.13-beautifulsoup4>         :param name: Character number, possibly in hexadecimal.
python3.13-beautifulsoup4>         """
python3.13-beautifulsoup4>         # TODO: This was originally a workaround for a bug in
python3.13-beautifulsoup4>         # HTMLParser. (http://bugs.python.org/issue13633) The bug has
python3.13-beautifulsoup4>         # been fixed, but removing this code still makes some
python3.13-beautifulsoup4>         # Beautiful Soup tests fail. This needs investigation.
python3.13-beautifulsoup4>         if name.startswith("x"):
python3.13-beautifulsoup4>             real_name = int(name.lstrip("x"), 16)
python3.13-beautifulsoup4>         elif name.startswith("X"):
python3.13-beautifulsoup4>             real_name = int(name.lstrip("X"), 16)
python3.13-beautifulsoup4>         else:
python3.13-beautifulsoup4> >           real_name = int(name)
python3.13-beautifulsoup4>                         ^^^^^^^^^
python3.13-beautifulsoup4> E           ValueError: invalid literal for int() with base 10: '2fontipt><!--</script><scriĐpt><┘┘┘┘╚┘┘┘┘┘┘┘pt><script<>!--</script6<\xa0<head/┬Xpe" charse/┬\x00ript><s\xa0■cript><!-pt><script<>!--</script6<\xa0<head/┬Xpe" charse/┬\x00ript><s\xa0■cript><!--</scri
python3.13-beautifulsoup4>
python3.13-beautifulsoup4> bs4/builder/_htmlparser.py:242: ValueError
python3.13-beautifulsoup4> =========================== short test summary info ============================
python3.13-beautifulsoup4> FAILED bs4/tests/test_fuzz.py::TestFuzz::test_deeply_nested_document_without_css[clusterfuzz-testcase-minimized-bs4_fuzzer-5984173902397440] - ValueError: invalid literal for int() with base 10: '2fontipt><!--</script>...
python3.13-beautifulsoup4> ============ 1 failed, 842 passed, 7 skipped, 3 deselected in 2.51s ============
```

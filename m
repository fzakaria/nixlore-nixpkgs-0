From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mutf8: 1.0.6 -> 1.1.1
Date: Tue, 14 Jul 2026 19:07:30 +0000
Message-ID: <541585.c4972956551@nixpkgs.nixlore.dev>
In-Reply-To: <541585@nixpkgs.nixlore.dev>
References: <541585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541585#issuecomment-4972956551
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks `androguard`:
>
> ```
> =================================== FAILURES ===================================
> _____________________________ StringTest.testMUTF8 _____________________________
> 
> self = <test_strings.StringTest testMethod=testMUTF8>
> 
>     def testMUTF8(self):
>         self.assertEqual("\x67", mutf8.decode(b"\x67"))
>         # # Null byte
>         self.assertEqual("\x00", mutf8.decode(b"\xc0\x80"))
>         self.assertEqual("\uacf0", mutf8.decode(b"\xea\xb3\xb0"))
>         # # Surrogates
>         self.assertEqual("🙏", mutf8.decode(b"\xed\xa0\xbd\xed\xb9\x8f"))
> >       self.assertEqual(
>             "\U00014f5c", mutf8.decode(b"\xed\xa1\x93\xed\xbd\x9c")
>         )
> E       AssertionError: '\U00014f5c' != '𤽜'
> E       - 𔽜
> E       + 𤽜
> 
> tests/test_strings.py:40: AssertionError
> =========================== short test summary info ============================
> FAILED tests/test_strings.py::StringTest::testMUTF8 - AssertionError: '\U00014f5c' != '𤽜'
> ```
This actually seems to be an error in androguard, as that particular character has a different codepoint: https://codepoints.net/U+24F5C

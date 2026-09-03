From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mutf8: 1.0.6 -> 1.1.1
Date: Thu, 03 Sep 2026 22:46:46 +0000
Message-ID: <549435.c5533110146@nixpkgs.nixlore.dev>
In-Reply-To: <549435@nixpkgs.nixlore.dev>
References: <549435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549435#issuecomment-5533110146
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549435`
Commit: `04ea019107e5c54115c85b3e877aa7857aec38ba`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- androguard
- apkleaks
- diffoscope
- fdroidserver
- jadx
- python313Packages.androguard
- python314Packages.androguard
- quark-engine

  :white_check_mark: 2 packages built:

- python313Packages.mutf8
- python314Packages.mutf8

---

Error logs: `x86_64-linux`

androguard
<pre>self = &lt;test_strings.StringTest testMethod=testMUTF8&gt;

    def testMUTF8(self):
        self.assertEqual(&quot;\x67&quot;, mutf8.decode(b&quot;\x67&quot;))
        # # Null byte
        self.assertEqual(&quot;\x00&quot;, mutf8.decode(b&quot;\xc0\x80&quot;))
        self.assertEqual(&quot;\uacf0&quot;, mutf8.decode(b&quot;\xea\xb3\xb0&quot;))
        # # Surrogates
        self.assertEqual(&quot;🙏&quot;, mutf8.decode(b&quot;\xed\xa0\xbd\xed\xb9\x8f&quot;))
&gt;       self.assertEqual(
            &quot;\U00014f5c&quot;, mutf8.decode(b&quot;\xed\xa1\x93\xed\xbd\x9c&quot;)
        )
E       AssertionError: &#x27;\U00014f5c&#x27; != &#x27;𤽜&#x27;
E       - 𔽜
E       + 𤽜

tests/test_strings.py:40: AssertionError
=========================== short test summary info ============================
FAILED tests/test_strings.py::StringTest::testMUTF8 - AssertionError: &#x27;\U00014f5c&#x27; != &#x27;𤽜&#x27;
=================== 1 failed, 133 passed in 67.08s (0:01:07) ===================</pre>

python313Packages.androguard
<pre>self = &lt;test_strings.StringTest testMethod=testMUTF8&gt;

    def testMUTF8(self):
        self.assertEqual(&quot;\x67&quot;, mutf8.decode(b&quot;\x67&quot;))
        # # Null byte
        self.assertEqual(&quot;\x00&quot;, mutf8.decode(b&quot;\xc0\x80&quot;))
        self.assertEqual(&quot;\uacf0&quot;, mutf8.decode(b&quot;\xea\xb3\xb0&quot;))
        # # Surrogates
        self.assertEqual(&quot;🙏&quot;, mutf8.decode(b&quot;\xed\xa0\xbd\xed\xb9\x8f&quot;))
&gt;       self.assertEqual(
            &quot;\U00014f5c&quot;, mutf8.decode(b&quot;\xed\xa1\x93\xed\xbd\x9c&quot;)
        )
E       AssertionError: &#x27;\U00014f5c&#x27; != &#x27;𤽜&#x27;
E       - 𔽜
E       + 𤽜

tests/test_strings.py:40: AssertionError
=========================== short test summary info ============================
FAILED tests/test_strings.py::StringTest::testMUTF8 - AssertionError: &#x27;\U00014f5c&#x27; != &#x27;𤽜&#x27;
=================== 1 failed, 133 passed in 66.18s (0:01:06) ===================</pre>

python314Packages.androguard
<pre>self = &lt;test_strings.StringTest testMethod=testMUTF8&gt;

    def testMUTF8(self):
        self.assertEqual(&quot;\x67&quot;, mutf8.decode(b&quot;\x67&quot;))
        # # Null byte
        self.assertEqual(&quot;\x00&quot;, mutf8.decode(b&quot;\xc0\x80&quot;))
        self.assertEqual(&quot;\uacf0&quot;, mutf8.decode(b&quot;\xea\xb3\xb0&quot;))
        # # Surrogates
        self.assertEqual(&quot;🙏&quot;, mutf8.decode(b&quot;\xed\xa0\xbd\xed\xb9\x8f&quot;))
&gt;       self.assertEqual(
            &quot;\U00014f5c&quot;, mutf8.decode(b&quot;\xed\xa1\x93\xed\xbd\x9c&quot;)
        )
E       AssertionError: &#x27;\U00014f5c&#x27; != &#x27;𤽜&#x27;
E       - 𔽜
E       + 𤽜

tests/test_strings.py:40: AssertionError
=========================== short test summary info ============================
FAILED tests/test_strings.py::StringTest::testMUTF8 - AssertionError: &#x27;\U00014f5c&#x27; != &#x27;𤽜&#x27;
=================== 1 failed, 133 passed in 67.05s (0:01:07) ===================</pre>

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gixy: 0.1.21 -> 0.2.54, switch upstream to maintained gixy-ng fork
Date: Mon, 28 Sep 2026 15:10:59 +0000
Message-ID: <527083.c5872827115@nixpkgs.nixlore.dev>
In-Reply-To: <527083@nixpkgs.nixlore.dev>
References: <527083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527083#issuecomment-5872827115
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of gixy's tests checks for a particular error message that was changed in Python 3.14
```


=================================== FAILURES ===================================
_ TestAddHeaderMultilineNoneValueFailsWithoutFix.test_in_operator_on_none_raises_typeerror _

self = <tests.plugins.test_add_header_multiline_none_value.TestAddHeaderMultilineNoneValueFailsWithoutFix object at 0x7ffff534fd90>

    def test_in_operator_on_none_raises_typeerror(self):
        """
        Demonstrate that using 'in' operator on None raises TypeError.
        This documents the root cause of issue #35.
        """
        value = None
    
>       with pytest.raises(
            TypeError, match="argument of type 'NoneType' is not iterable"
        ):
E       AssertionError: Regex pattern did not match.
E         Expected regex: "argument of type 'NoneType' is not iterable"
E         Actual message: "argument of type 'NoneType' is not a container or iterable"

tests/plugins/test_add_header_multiline_none_value.py:131: AssertionError
```

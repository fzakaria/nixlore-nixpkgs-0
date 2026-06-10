From: "sivizius" <sivizius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: add golden test for junitXml test report
Date: Wed, 10 Jun 2026 11:11:21 +0000
Message-ID: <510884.rc3387753293@nixpkgs.nixlore.dev>
In-Reply-To: <510884.patch.17e11bdaeb28@nixpkgs.nixlore.dev>
References: <510884@nixpkgs.nixlore.dev> <510884.patch.17e11bdaeb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510884#discussion_r3387753293
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/tests/test_junit_xml.py b/nixos/lib/test-driver/src/tests/test_junit_xml.py
> @@ -0,0 +1,55 @@
> [...]
> +        return False
> +    if (e1.text or "").strip() != (e2.text or "").strip():
> +        return False
> +    if (e1.tail or "").strip() != (e2.tail or "").strip():
> +        return False
> +    if len(e1) != len(e2):
> +        return False
> +    return all(elements_equal(c1, c2) for c1, c2 in zip(e1, e2, strict=True))

To avoid double negation (»If LHS is not equal to RHS, return not true«), perhaps:

```python
def elements_equal(lhs: ET.Element, rhs: ET.Element) -> bool:
    """Recursively compare two XML elements for equality."""
    return (
        len(lhs) == len(rhs)
        and lhs.tag == rhs.tag
        and lhs.attrib == rhs.attrib
        and (lhs.text or "").strip() == (rhs.text or "").strip()
        and (lhs.tail or "").strip() == (rhs.tail or "").strip()
        and all(elements_equal(lhs, rhs) for lhs, rhs in zip(lhs, rhs, strict=True))
    )
```

(Bonus: fewer lines :D)

NOTE: LHS/RHS means: left/right-hand side…this is more of a stylistic suggestion.

Additionally: 

1. Checking the lengths is probably the fastest check (should be O(1), r?), so if performance ever becomes an issue, it’s probably best to check this first.

2. Comparing strings depends upon the length, which is probably rather short anyway and only the comparison of strings of the same length is somewhat costly.

3. [`attrib` is a dictionary](https://docs.python.org/3/library/xml.etree.elementtree.html#xml.etree.ElementTree.Element.attrib), which is ordered but `==` will ignore order. I guess, this is intended, i.e. the order of attributes should not carry any semantics?
   > A dictionary containing the element’s attributes. Note that while the attrib value is always a real mutable Python dictionary, an ElementTree implementation may choose to use another internal representation, and create the dictionary only if someone asks for it. To take advantage of such implementations, use the dictionary methods below whenever possible.

    However, some complex comparison logic, which might or might not avoid allocations, etc. is probably not worth it without actually benchmarking it. The number of those attributes is rather small anyway.

4. `.strip()` makes the comparison slightly more costly and it does not strip whitespace before and after lines within the text. Different indentation will thus result in `False`. `\r\n` vs. `\n`, `\t` vs. ` ` as well. Not sure whether all of this is an issue. 
   Perhaps:

   ```python
   def strings_equal(lhs: str, rhs: str) -> bool:
       lhs = lhs.strip().splitlines()
       rhs = rhs.strip().splitlines()
       return (
           len(lhs) == len(rhs) 
           and all(lhs.strip() == rhs.strip() for lhs, rhs in zip(lhs, rhs, strict=True))
       )
   ```

   NOTE: `lhs.strip().splitlines()` ensures that empty leading/trailing are ignored, i.e.:

   ```python
   > strings_equal(
       "\n\nHello\nWorld",
       "Hello\nWorld\n",
   )
   True
   ```

   NOTE: [`splitlines`](https://docs.python.org/3/library/stdtypes.html#str.splitlines) splits at `\r\n`, `\n` and some other strings.

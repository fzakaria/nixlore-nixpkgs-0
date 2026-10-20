From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: toml-sort
Date: Tue, 20 Oct 2026 03:16:17 +0000
Message-ID: <576211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576211
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A toml-sort

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349617012

### Relevant log output

```console
tests/test_toml_sort.py:177: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
toml_sort/tomlsort.py:782: in sorted
    sorted_toml = self.toml_doc_sorted(toml_doc)
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
toml_sort/tomlsort.py:768: in toml_doc_sorted
    self.toml_elements_sorted(item, sorted_document),
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
toml_sort/tomlsort.py:576: in toml_elements_sorted
    for item in self.sorted_children_table(original.keys, original.children):
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
toml_sort/tomlsort.py:526: in sorted_children_table
    non_tables = self.sort_items(
toml_sort/tomlsort.py:493: in sort_items
    item.value = self.sort_item(item.keys, item.value)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
toml_sort/tomlsort.py:419: in sort_item
    return self.sort_inline_table(keys, item, indent_depth=indent_depth)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
toml_sort/tomlsort.py:460: in sort_inline_table
    new_table.append(
/nix/store/35palqa1r7yr932z50f5wpharq7izml7-python3.14-tomlkit-0.15.1/lib/python3.14/site-packages/tomlkit/items.py:2033: in append
    self._validate_child(_item)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = {'module': 'com.example:foo'}, _item = {'ref': 'fooVersion'}

    def _validate_child(self, _item: Item) -> None:
        if isinstance(_item, Table):
>           raise ValueError("Inline tables cannot contain a table")
E           ValueError: Inline tables cannot contain a table

/nix/store/35palqa1r7yr932z50f5wpharq7izml7-python3.14-tomlkit-0.15.1/lib/python3.14/site-packages/tomlkit/items.py:2053: ValueError
=========================== short test summary info ============================
FAILED tests/test_toml_sort.py::test_tomlsort[gradle-version-catalog-gradle-version-catalog-args0] - ValueError: Inline tables cannot contain a table
=================== 1 failed, 47 passed, 2 xfailed in 2.83s ====================
```

### Additional context

_No response_

### System metadata

N/A

### Notify maintainers

@isabelroses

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
GitHub: https://github.com/NixOS/nixpkgs/issues/576211

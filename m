From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Feature Request: NixOS test `testScript` in a separate file
Date: Wed, 01 Jul 2026 20:31:25 +0000
Message-ID: <537565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537565
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Rationale

Writing test scripts as plain strings within Nix code removes most of the features provided by modern IDEs when writing plain Python code, such as error highlighting, refactoring, and type hints. Being able to easily write test code as separate files would bring these features back to NixOS test scripts, making for a more pleasant editing experience, fewer trivial errors during development, faster development, and more opportunities for tool support (linters, formatters, and the like).

## Possible implementation

- `testScript` could be extended to accept a _path_ value in addition to the current function/string API.
- The Python script would:
   - Import all the NixOS test framework functions used by the script.
   - Define a function with a name of `test_script`. The function takes arguments corresponding to all the `nodes`+`containers` names.

This way the inline and extracted code would be virtually identical, except for a few extra lines and indentation inside the `test_script` function. The user could also add a small `if __name__ == "__main__":` block to run `test_script` interactively.

For example, the test Nix file could have a line like this:

```nix
testScript = ./test.py;
```

`test.py` could look like this:

```python
[omitted content injected by https://github.com/NixOS/nixpkgs/blob/3a49a85dc0195d08d0d090f31ec73d64119998c3/nixos/lib/testing/driver.nix]

start_all()

machine.wait_for_unit("foo")
```

Open issue: It would be useful to be able to pass other information to the test script, such as usernames or port numbers. Not sure how they should be specified, though. Making the configuration of each node/container a field on the relevant object might work, allowing the user to reference things like `machine.config.users.users.alice.uid` in the Python code.

## Notify Maintainers

@tfc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537565

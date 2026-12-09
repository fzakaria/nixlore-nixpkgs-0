From: "NomAnor" <NomAnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.pyqtgraph
Date: Wed, 09 Dec 2026 14:38:45 +0000
Message-ID: <599862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599862
X-GitHub-Login: NomAnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Steps to reproduce

curl https://hydra.nixos.org/build/356234353/reproduce | bash

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/356234353

### Relevant log output
```console
xs = array([0, 1, 2, 3, 4], dtype=uint16)
ys = array([    0, 65535, 65534, 65533, 65532], dtype=uint16)
connect = array([0, 1, 0, 1, 0])
expected = [(<ElementType.MoveToElement: 0>, 0.0, 0.0), (<ElementType.MoveToElement: 0>, 1.0, 65535.0), (<ElementType.LineToElement: 1>, 2.0, 65534.0), (<ElementType.MoveToElement: 0>, 3.0, 65533.0), (<ElementType.LineToElement: 1>, 4.0, 65532.0)]

    @pytest.mark.parametrize(
        "xs, ys, connect, expected", [
            *(
                (
                    np.arange(6, dtype=dtype), np.arange(0, -6, step=-1).astype(dtype), 'all',
                    _handle_underflow(dtype,
                                      (MoveToElement, 0.0, 0.0),
                                      (LineToElement, 1.0, -1.0),
                                      (LineToElement, 2.0, -2.0),
                                      (LineToElement, 3.0, -3.0),
                                      (LineToElement, 4.0, -4.0),
                                      (LineToElement, 5.0, -5.0)
                                      )
                ) for dtype in _dtypes
            ),
            *(
                (
                    np.arange(6, dtype=dtype), np.arange(0, -6, step=-1).astype(dtype), 'pairs',
                    _handle_underflow(dtype,
                                      (MoveToElement, 0.0, 0.0),
                                      (LineToElement, 1.0, -1.0),
                                      (MoveToElement, 2.0, -2.0),
                                      (LineToElement, 3.0, -3.0),
                                      (MoveToElement, 4.0, -4.0),
                                      (LineToElement, 5.0, -5.0),
                                      )
                ) for dtype in _dtypes
            ),
            *(
                (
                    np.arange(5, dtype=dtype), np.arange(0, -5, step=-1).astype(dtype), 'pairs',
                    _handle_underflow(dtype,
                                      (MoveToElement, 0.0, 0.0),
                                      (LineToElement, 1.0, -1.0),
                                      (MoveToElement, 2.0, -2.0),
                                      (LineToElement, 3.0, -3.0),
                                      (MoveToElement, 4.0, -4.0)
                                      )
                ) for dtype in _dtypes
            ),
            # NaN types don't coerce to integers, don't test for all types since that doesn't make sense
            (
                np.arange(5), np.array([0, -1, np.nan, -3, -4]), 'finite', (
                    (MoveToElement, 0.0, 0.0),
                    (LineToElement, 1.0, -1.0),
                    (LineToElement, 1.0, -1.0),
                    (MoveToElement, 3.0, -3.0),
                    (LineToElement, 4.0, -4.0)
                )
            ),
            (
                np.array([0, 1, np.nan, 3, 4]), np.arange(0, -5, step=-1), 'finite', (
                    (MoveToElement, 0.0, 0.0),
                    (LineToElement, 1.0, -1.0),
                    (LineToElement, 1.0, -1.0),
                    (MoveToElement, 3.0, -3.0),
                    (LineToElement, 4.0, -4.0)
                )
            ),
            *(
                (
                    np.arange(5, dtype=dtype), np.arange(0, -5, step=-1).astype(dtype), np.array([0, 1, 0, 1, 0]),
                    _handle_underflow(dtype,
                                      (MoveToElement, 0.0, 0.0),
                                      (MoveToElement, 1.0, -1.0),
                                      (LineToElement, 2.0, -2.0),
                                      (MoveToElement, 3.0, -3.0),
                                      (LineToElement, 4.0, -4.0)
                                      )
                ) for dtype in _dtypes
            ),
            # Empty path with all types of connection
            *(
                (
                    np.arange(0), np.arange(0, dtype=dtype), conn, ()
                ) for conn in ['all', 'pairs', 'finite', np.array([])] for dtype in _dtypes
            ),
        ]
    )
    def test_arrayToQPath(xs, ys, connect, expected):
        path = arrayToQPath(xs, ys, connect=connect)
        element = None
        for i in range(path.elementCount()):
            # nan elements add two line-segments, for simplicity of test config
            # we can ignore the second segment
            if element is not None and (eq(element.x, np.nan) or eq(element.y, np.nan)):
                continue
            element = path.elementAt(i)
>           assert eq(expected[i], (element.type, element.x, element.y))
E           assert False
E            +  where False = eq((<ElementType.MoveToElement: 0>, 0.0, 0.0), (<ElementType.MoveToElement: 0>, 1.0, 65535.0))

tests/test_functions.py:417: AssertionError
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67-1-lts, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36.0`
 - nixpkgs: `/nix/store/cavhnin243v33hrvcf07w1qcjgpschc9-nixpkgs-23.05/nixpkgs`

### Notify maintainers

@k0ral
@doronbehar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/599862

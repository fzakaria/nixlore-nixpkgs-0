From: "LVy-H" <LVy-H@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sage: Sagemath is failed to build
Date: Sun, 26 Oct 2025 13:23:34 +0000
Message-ID: <455853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455853
X-GitHub-Login: LVy-H
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The sage package is failed to build in my system. It is reported with some tests failed, notably because Integer Overflow.
Previously, I still used it well, but when I decided to update my system with `flake update` in 25/10, the system return an error that said something wrong with python and gmpy2.
After lookup the error, I successfully rebuild my system on new flake.lock after remove sage in my package list.

### Steps to reproduce

Install sage system-wide with
```
environment.systemPackages = with pkgs; [
sage
];
```
Using flake with those as inputs
```
inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
```
Run
```
sudo nix flake update
```
Then run
```
sudo nixos-rebuild switch
```
### Expected behaviour

Sage successfully to build.

### Screenshots

_No response_

### Relevant log output
```console
// Log of nix log /nix/store/0d7d3s159xga9jl3pm3a602kxw4v8rfr-python3.13-gmpy2-2.2.1.drv > /tmp/nix-error-log
============================= test session starts ==============================
platform linux -- Python 3.13.8, pytest-8.4.2, pluggy-1.6.0

  Mutliple-precision library:     GMP 6.3.0
  Floating-point library:         MPFR 4.2.2
  Complex library:                MPC 1.3.1

rootdir: /build/source
configfile: pyproject.toml
plugins: hypothesis-6.136.9
collected 346 items                                                            

test/test_consts.py ....                                                 [  1%]
test/test_context.py ..........                                          [  4%]
test/test_functions.py ................................................. [ 18%]
........................................................................ [ 39%]
..................                                                       [ 44%]
test/test_generic.py .......                                             [ 46%]
test/test_misc.py ..                                                     [ 46%]
test/test_mpc.py ...................                                     [ 52%]
test/test_mpfr.py ................................                       [ 61%]
test/test_mpq.py ................................                        [ 70%]
test/test_mpz.py .F..................................................... [ 86%]
...........................                                              [ 94%]
test/test_xmpz.py ...................                                    [100%]

=================================== FAILURES ===================================
______________________________ test_mpz_to_bytes _______________________________

x = -1, length = 0, byteorder = 'big', signed = True

    @settings(max_examples=1000)
    @given(integers(), integers(min_value=0, max_value=10000),
           sampled_from(['big', 'little']), booleans())
    @example(0, 0, 'big', False)
    @example(0, 0, 'little', False)
    @example(0, 1, 'big', False)
    @example(128, 1, 'big', True)
    @example(128, 1, 'little', True)
    @example(-129, 1, 'big', True)
    @example(-129, 1, 'little', True)
    @example(-1, 0, 'big', True)
    @example(-2, 0, 'big', True)
    @example(-2, 0, 'little', True)
    @example(42, 1, 'big', False)
    @example(42, 1, 'little', False)
    @example(42, 3, 'big', False)
    @example(42, 3, 'little', False)
    @example(1000, 2, 'big', False)
    @example(1000, 4, 'big', False)
    @example(-2049, 1, 'big', True)
    @example(-65281, 3, 'big', True)
    @example(-65281, 3, 'little', True)
    def test_mpz_to_bytes(x, length, byteorder, signed):
        try:
>           rx = x.to_bytes(length, byteorder, signed=signed)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E           OverflowError: int too big to convert

test/test_mpz.py:71: OverflowError

During handling of the above exception, another exception occurred:

    @settings(max_examples=1000)
>   @given(integers(), integers(min_value=0, max_value=10000),
                   ^^^
           sampled_from(['big', 'little']), booleans())

test/test_mpz.py:48: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/y0hx5yql72n62amyjkccv28fkfw7wyqj-python3.13-hypothesis-6.136.9/lib/python3.13/site-packages/hypothesis/core.py:1599: in _raise_to_user
    raise the_error_hypothesis_found
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

x = -1, length = 0, byteorder = 'big', signed = True

    @settings(max_examples=1000)
    @given(integers(), integers(min_value=0, max_value=10000),
           sampled_from(['big', 'little']), booleans())
    @example(0, 0, 'big', False)
    @example(0, 0, 'little', False)
    @example(0, 1, 'big', False)
    @example(128, 1, 'big', True)
    @example(128, 1, 'little', True)
    @example(-129, 1, 'big', True)
    @example(-129, 1, 'little', True)
    @example(-1, 0, 'big', True)
    @example(-2, 0, 'big', True)
    @example(-2, 0, 'little', True)
    @example(42, 1, 'big', False)
    @example(42, 1, 'little', False)
    @example(42, 3, 'big', False)
    @example(42, 3, 'little', False)
    @example(1000, 2, 'big', False)
    @example(1000, 4, 'big', False)
    @example(-2049, 1, 'big', True)
    @example(-65281, 3, 'big', True)
    @example(-65281, 3, 'little', True)
    def test_mpz_to_bytes(x, length, byteorder, signed):
        try:
            rx = x.to_bytes(length, byteorder, signed=signed)
        except OverflowError:
>           with raises(OverflowError):
                 ^^^^^^^^^^^^^^^^^^^^^
E           Failed: DID NOT RAISE <class 'OverflowError'>
E           Falsifying explicit example: test_mpz_to_bytes(
E               x=-1,
E               length=0,
E               byteorder='big',
E               signed=True,
E           )

test/test_mpz.py:73: Failed
============================= slowest 10 durations =============================
1.12s call     test/test_mpq.py::test_mpq_hash
0.96s call     test/test_mpz.py::test_mpz_from_bytes
0.60s call     test/test_mpq.py::test_mpq_to_from_binary
0.57s call     test/test_mpz.py::test_mpz_is_probab_prime
0.54s call     test/test_mpc.py::test_mpc_hash
0.51s call     test/test_mpz.py::test_mpz_arithmetics
0.48s call     test/test_mpz.py::test_mpz_pack_unpack_bulk
0.38s call     test/test_mpz.py::test_mpz_hash
0.36s call     test/test_mpz.py::test_mpz_to_from_binary
0.35s call     test/test_mpfr.py::test_mpfr_hash
=========================== short test summary info ============================
FAILED test/test_mpz.py::test_mpz_to_bytes - Failed: DID NOT RAISE <class 'OverflowError'>
Falsifying explicit example: test_mpz_to_bytes(
    x=-1,
    length=0,
    byteorder='big',
    signed=True,
)
======================== 1 failed, 345 passed in 8.55s =========================
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.17.2, NixOS, 25.11 (Xantusia), 25.11.20251025.6a08e6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/455853

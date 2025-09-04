From: "elbaro" <elbaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: fails to build
Date: Thu, 04 Sep 2025 17:55:09 +0000
Message-ID: <440210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440210
X-GitHub-Login: elbaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Since around https://github.com/NixOS/nixpkgs/pull/436667 , nixos-rebuild + CUDA started to build `pkgs.firefox` locally.


The local build fails with errors:

```sh
WARN: Skip geckoservo::NO_MUTATION_CLOSURE - (not `pub`).
WARN: Skip geckoservo::DUMMY_URL_DATA - (not `no_mangle`).
WARN: Skip geckoservo::DUMMY_CHROME_URL_DATA - (not `no_mangle`).
WARN: Skip style::STATIC_ATOM_COUNT - (not `pub`).
WARN: Skip style::SOURCE_ORDER_BITS - (not `pub`).
WARN: Skip style::SOURCE_ORDER_MAX - (not `pub`).
WARN: Skip style::SOURCE_ORDER_MASK - (not `pub`).
WARN: Skip style::PROXIMITY_INFINITY - (not `pub`).
WARN: Skip style::UNSIGNED_LONG_MAX - (not `pub`).
WARN: Skip style::NEWTON_METHOD_ITERATIONS - (not `pub`).
WARN: Skip style::MEMSET_CLEAR_THRESHOLD - (not `pub`).
WARN: Skip style::DEFAULT_STATISTICS_THRESHOLD - (not `pub`).
WARN: Skip style::DEFAULT_DISABLE_STYLE_SHARING_CACHE - (not `no_mangle`).
WARN: Skip style::DEFAULT_DUMP_STYLE_STATISTICS - (not `no_mangle`).
WARN: Skip style::ENVIRONMENT_VARIABLES - (not `no_mangle`).
WARN: Skip style::CHROME_ENVIRONMENT_VARIABLES - (not `no_mangle`).
WARN: Skip style::ANCESTOR_COUNT_LIMIT - (not `pub`).
WARN: Skip style::EMPTY_PSEUDO_ARRAY - (not `pub`).
WARN: Skip style::EMPTY_PSEUDO_ARRAY - (not `pub`).
WARN: Skip style::STYLO_MAX_THREADS - (not `pub`).
WARN: Skip style::UNREGISTERED - (not `no_mangle`).
WARN: Skip style::RULE_TREE_GC_INTERVAL - (not `pub`).
WARN: Skip style::DANGLING_PTR - (not `pub`).
WARN: Skip style::NAME - (not `no_mangle`).
WARN: Skip style::MAX - (not `pub`).
WARN: Skip style::RARE_PSEUDO_CLASS_STATES - (not `pub`).
WARN: Skip style::HTML_SPACE_CHARACTERS - (not `no_mangle`).
WARN: Skip style::IMPORTANT_FORBIDDEN - (Unsupported expression. Expr::MethodCall { attrs: [], receiver: Expr::Path { attrs: [], qself: None, path: Path { leading_colon: None, segments: [PathSegment { ident: Ident(CssRuleType), arguments: PathArgume>
WARN: Skip style::CONTAINER_FEATURES - (not `no_mangle`).
WARN: Skip style::IS_SERVO_NONINCREMENTAL_LAYOUT - (not `no_mangle`).
WARN: Skip style::BITS_PER_ENTRY - (not `pub`).
WARN: Skip style::BITS_PER_ENTRY - (not `pub`).
WARN: Skip style::RAD_PER_DEG - (not `pub`).
WARN: Skip style::TRANSPARENT_BLACK - (Unsupported call expression. Expr::Call { attrs: [], func: Expr::Path { attrs: [], qself: None, path: Path { leading_colon: None, segments: [PathSegment { ident: Ident(Self), arguments: PathArguments::None }, P>
WARN: Skip style::BLACK - (Unsupported call expression. Expr::Call { attrs: [], func: Expr::Path { attrs: [], qself: None, path: Path { leading_colon: None, segments: [PathSegment { ident: Ident(Self), arguments: PathArguments::None }, PathSep, Path>
WARN: Skip style::WHITE - (Unsupported call expression. Expr::Call { attrs: [], func: Expr::Path { attrs: [], qself: None, path: Path { leading_colon: None, segments: [PathSegment { ident: Ident(Self), arguments: PathArguments::None }, PathSep, Path>
WARN: Skip style::SCALE - (not `pub`).
WARN: Skip style::BLACK - (Unsupported path expression. Path { leading_colon: None, segments: [PathSegment { ident: Ident(generic), arguments: PathArguments::None }, PathSep, PathSegment { ident: Ident(SVGPaintKind), arguments: PathArguments::None }>
ERROR: Conflicting name for constant style::CalcUnits::LENGTH.
WARN: Skip style::INITIAL_VALUE - (not `pub`).
WARN: Skip style::INITIAL_VALUE - (not `pub`).
WARN: Skip style::INITIAL_VALUE - (not `pub`).
ERROR: Parsing crate `style`:`/build/firefox-142.0.1/servo/components/style/values/specified/basic_shape.rs`:
Error("unexpected end of input, expected an expression")
Try running `rustc -Z parse-crate-root-only /build/firefox-142.0.1/servo/components/style/values/specified/basic_shape.rs` to see a nicer error message
ERROR: Couldn't generate bindings for /build/firefox-142.0.1.

make[2]: *** [backend.mk:1943: layout/style/.deps/ServoStyleConsts.h.stub] Error 1
make[2]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/build/firefox-142.0.1/objdir/dom/bindings'
touch ipdl.track
make[3]: Leaving directory '/build/firefox-142.0.1/objdir/ipc/ipdl'
make[2]: Leaving directory '/build/firefox-142.0.1/objdir'
make[1]: *** [/build/firefox-142.0.1/config/recurse.mk:34: export] Error 2
make[1]: Leaving directory '/build/firefox-142.0.1/objdir'
make: *** [/build/firefox-142.0.1/config/rules.mk:359: default] Error 2
```


### Steps to reproduce

```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
...

  programs.firefox.enable = true;
  programs.firefox.package = pkgs.firefox;  # not -bin
```

### Expected behaviour

download the binary cache, or local build success

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Recently firefox is added to cuda-stable but no new build is triggered yet:
https://hydra.nix-community.org/jobset/nixpkgs/cuda-stable


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.05 (Warbler), 25.05.20250903.0e6684e`

### Notify maintainers

@lovesegfault @mweinelt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440210

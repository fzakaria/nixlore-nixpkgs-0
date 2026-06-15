From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.cli.toCommandLine: not capable of processing list values like deprecated toGNUCommandLine
Date: Mon, 15 Jun 2026 01:20:59 +0000
Message-ID: <531838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531838
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

#404233 introduced `lib.cli.toCommandLine` and deprecated `lib.cli.toGNUCommandLine` under the assumption that the new function is, at least, as powerful as the old function but easier to maintain & extend.

However, if I’m not mistaken, my use case of `toGNUCommandLine` cannot be fulfilled by `toCommandLine` because `toCommandLine` does not support values of type list to be combined into a single argument.

I need values submitted via a list are concatenated together to a single argument because this is the format that Tailscale requires for its CLI. E.g. `advertise-tags = [ "foo" "bar" ];` must be converted to `--advertise-tags=foo,bar` and NOT to `--advertise-tags=foo --advertise-tags=bar`.

### Steps to reproduce

`toCommandLine` effectively has the following options to modify its behavior, but no combination of those allows to change this behavior accordingly:
- *option* only affects the non-value part
- *sep* only affects the non-value part as well
- *explicitBool* only affects boolean values
- *formatArg* gets already elements of list passed one-by-one and not the full list

I tried the following to get the behavior for lists I need, without success:
```nix
lib.cli.toCommandLine (
  name:
  {
    option="--${name}";
    sep="=";
    explicitBool=true;
    formatArg=
      val:
      if builtins.isList val then
        builtins.concatStringsSep "," val
      else
        lib.generators.mkValueStringDefault { } val;
  }
)
```

### Expected behaviour

My current use case (see [file in my GitHub repo](https://github.com/Zocker1999NET/server/blob/f035a38f0b0ca9d2b4e87f61daa8968a9b38add1/nix/nixosModules/extends/tailscale.nix#L4-L10) for full context): 
```nix
toTsCli = lib.cli.toGNUCommandLine {
  mkBool = k: v: lib.singleton "--${k}=${lib.boolToString v}";
  mkList = k: v: lib.singleton "--${k}=${builtins.concatStringsSep "," v}";
  mkOption =
    k: v:
    if v == null then [ ] else lib.singleton "--${k}=${lib.generators.mkValueStringDefault { } v}";
};
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I consider this a bug because in PR #404233 there was no discussion about this reduction in functionality.

I intend to upstream this use case later on.

### System metadata

not relevant for this issue

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/531838

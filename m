From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/test-driver: having >254 nodes gives weird error
Date: Sun, 08 Feb 2026 19:20:16 +0000
Message-ID: <488423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488423
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Having a VM test-case with >254 nodes isn't handled gracefully and gives a weird error-message:

```
       error: attribute 'node98' missing
       at /home/ma27/Projects/nixpkgs/nixos/lib/testing/network.nix:141:21:
          140|           readOnly = true;
          141|           default = nodeNumbers.${config.virtualisation.test.nodeName};
             |                     ^
          142|           description = ''
       Did you mean one of node18, node198, node28, node38 or node48?
```

Came up in a code-review: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2779667475

### Steps to reproduce

Given a VM test-case like

```nix
with import ./. {};
testers.runNixOSTest {
  name = "foo";
  nodes = lib.listToAttrs (builtins.genList (n: lib.nameValuePair "node${toString n}" {}) 256);
  testScript = ''
    start_all()
  '';
}
```

### Expected behaviour

I agree that it's questionable to have a test with that many nodes (given current RAM prices in particular!). However, I do think that this case should be handled a little more gracefully by the Nix code, i.e. if there are more nodes than what fits into a `/24` network, raise an error explaining this.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

not relevant.

### Notify maintainers

cc @tfc @kmein 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488423

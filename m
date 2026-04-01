From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tdarr-node: Missing CCExtractor
Date: Wed, 01 Apr 2026 11:29:49 +0000
Message-ID: <505669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505669
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I set up the node to use my debian tdarr server and see that an server:
```log
[2026-04-01T13:14:20.250] [WARN] Tdarr_Node - Scanner test 4: CCExtractor not working:"Unable to run CCExtractor exit code 1"

CCExtractor is only used to detect closed captions in video files. If you are not needing to detect closed captions, you can ignore this message.
```
All other logs are ok. I think it's a mismatch in the default.nix. There the CCExtractor goes into the server.

### Steps to reproduce

Install the tdarr node and link it to a tdarr server

### Expected behaviour

CCExtractor should work

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I used an overlay because the tdarr version is quite old, My debian tdarr server runs a newer one. here is my used overlay:
```nix
final: prev: {
  tdarr-node = prev.tdarr-node.overrideAttrs (old: {
    version = "2.60.01";

    src = prev.fetchzip {
      url = "https://storage.tdarr.io/versions/2.60.01/linux_x64/Tdarr_Node.zip";
      sha256 = "sha256-gUr6KJFR6pKtOKlCCE9Vx+cost3wybo+EBC1d3PVwxg=";
      stripRoot = false;
    };
  });
}
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.20, NixOS, 26.05 (Yarara), 26.05pre971119.8110df5ad7ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/275yhci54xzfhis2rrkaqsqpa5bjkprb-nixos/nixos`

### Notify maintainers

@Mistyttm

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505669

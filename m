From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: unknown option `--no-link'
Date: Wed, 25 Feb 2026 15:18:15 +0000
Message-ID: <494065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494065
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Currently, there doesn't seem to be a way to produce no `result` link when building with `nixos-rebuild-ng`:

```shell
$ nixos-rebuild  build-image --no-link --image-variant virtualbox --flake './#ovabase' --builders ''
/nix/store/n8kg89j678zn2kma4a3wrxq7w6fvqa0r-nixos-rebuild/bin/nixos-rebuild: unknown option `--no-link'

$ nixos-rebuild  build-image --no-out-link --image-variant virtualbox --flake './#ovabase' --builders ''
/nix/store/n8kg89j678zn2kma4a3wrxq7w6fvqa0r-nixos-rebuild/bin/nixos-rebuild: unknown option `--no-out-link'

$ nixos-rebuild  build-image --no-build-output --image-variant virtualbox --flake './#base''
building the system configuration...
error: unrecognised flag '--no-build-output'

$ nixos-rebuild build-image --option no-out-link true --image-variant virtualbox --flake './#ovabase' --builders '' && ls -l result
lrwxrwxrwx 1 confus users 118 Feb 25 16:07 result -> /nix/store/nj225pxz05lbaw1yhvv9w0l81ldafvkf-nixos-virtualbox-26.05.8bb5646-x86_64-linux
 # ...same for "no-ouptut-link" and "no-link" with "--option" as above
```

The [man-page of nixos-rebuild](https://github.com/NixOS/nixpkgs/blob/613a7dc8a7bd7c4d2b5fe391f17a7583decd0b4d/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd?plain=1#L332) seems to say, that `--no-link` should be a recognized option.

### Expected behaviour

Some way to not produce a result link at all and/or rename the output link

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69, NixOS, 26.05 (Yarara), 26.05.20260208.d6c7193`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/cnrl1vk26s9xjxc8bgkvzxmbg5srh4jw-gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`
```

### Notify maintainers

@thiagokokada 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/494065

From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/installer-tools: nixos-version forces GTK icon cache rebuild on unrelated commits
Date: Fri, 30 Oct 2026 21:30:43 +0000
Message-ID: <581144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581144
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

GTK icon caches and glib GSettings derivations are regenerated on every commit to a flake. This makes trivial changes require larger rebuilds than expected.

### Steps to reproduce

1. Use a flake config with `gtk.iconCache.enable = true` being effectively set
2. Set `system.configurationRevision = mkIf (self ? rev) self.rev;` (`self` being the flake)
3. Rebuild, make trivial change, commit and rebuild
4. Note `system-path` is rebuilt and `gtk-update-icon-cache` re-scans every icon theme under `/run/current-system/sw/share/icons`, despite nothing relevant changed.

### Expected behaviour

The icon caches should not need to be rebuilt for such unrelated change, given they take nontrivial processing amount to regenerate.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This is effectively the same report as #209835 but now with gtk based tools. Through I'm sure that a similar package exclude option could be introduced here as it was added then, I think this further shows the immediate advantage given by making `nixos-version` dynamically resolving the data it wants to display.

And I do not see any immediate reason why `nixos-version` is implemented like it implemented now, except for simplicity.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.05 (Yarara), 26.05.20261017.896941e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/fs5wnqf39nkm56wg2lw9826fjbj191n2-source`

### Notify maintainers

No maintainers are listed explicitly. Most recent changes on master indicate:

@thiagokokada

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581144

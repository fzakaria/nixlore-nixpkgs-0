From: "Gabgobie" <Gabgobie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: samba4Full: is not full (missing clustering support)
Date: Fri, 19 Jun 2026 00:13:36 +0000
Message-ID: <533147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533147
X-GitHub-Login: Gabgobie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The samba4Full package is compiled without the [`--with-cluster-support`](https://wiki.samba.org/index.php/Getting_and_Building_CTDB) flag.

https://github.com/NixOS/nixpkgs/blob/bd0ff2d3eac24699c3664d5966b9ef36f388e2ca/pkgs/servers/samba/4.x.nix

https://github.com/NixOS/nixpkgs/blob/f3cbc10697c089fc4ab3668aadf20daa3953a8b1/pkgs/top-level/all-packages.nix#L7711-L7720

There is no override/option(?) for clustering yet.

### Steps to reproduce

- configure samba with [`services.samba.package = pkgs.samba4Full`](https://search.nixos.org/options?channel=26.05&query=services.samba#show=option%253Aservices.samba.package)
- ```
  [youruser@yourmachine:~]$ smbd -b

  [...]

  Cluster support features:
     NONE

  [...]
  ```

### Expected behaviour

I'd expect `samba4Full` to be built with all features.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

https://discourse.nixos.org/t/how-can-i-get-samba-ctdb/78249

I tried overriding the package to compile with clustering support myself but it failed due to FHS paths. This attempt is documented in the Discourse help request but I believe that this should actually be fixed on the package level.

Weakly related to #532714

### System metadata

Irrelevant in this context

### Notify maintainers

@aneeshusa 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/533147

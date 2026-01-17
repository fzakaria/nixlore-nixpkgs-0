From: "nsf-name" <nsf-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/unbound: declarative views break unbound
Date: Sat, 17 Jan 2026 02:38:40 +0000
Message-ID: <480886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480886
X-GitHub-Login: nsf-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When attempting to make an Unbound configuration that declaratively lists a set of views, it can break in unexpected ways. For instance:
```nix
# this would go into services.unbound.settings
      view = [
        {
          name = "\"internal\"";
          view-first = "yes";
          access-control-view = [ "10.100.1.0/24 allow" ];
          local-zone = [ "\"internal.\" static" ];
          local-data = [
            "\"site.internal. A 10.100.1.1.\""
          ];
        }
        {
          name = "\"egress\"";
          access-control-view = [ "10.100.0.0/24 allow" ];
        }
```
actually outputs:
```conf
view:
  access-control-view: 10.100.1.0/24 allow
  local-data: "site.internal. A 10.100.1.1."
  local-zone: "internal." static
  name: "internal"
  view-first: yes
view:
  access-control-view: 10.100.0.0/24 allow
  name: "egress"
```
When attempting to run this, Unbound will crash with reason `error: view without name`. `name` must be the first field of a view for it to work correctly.

### Steps to reproduce

- Make a view with `unbound.settings`, as seen above
- `nixos-rebuild switch`
- Unbound will crash

### Expected behaviour

It should put the name field first

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.61, NixOS, 25.11 (Xantusia), 25.11.20260107.d351d06`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/l04691r5xf6gj386nd8qqigdk29is7yd-source`

### Notify maintainers

@Scrumplex 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/480886

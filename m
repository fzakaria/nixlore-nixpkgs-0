From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.formats.toml: strings are generated in single quotes, which isn't recognized by some programs
Date: Sun, 26 Apr 2026 07:16:45 +0000
Message-ID: <513610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513610
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Since the change from Remarshal to Go-TOML in #512319 (I skipped yj), TOML files are generated with single quotes, which isn't recognized by some programs (Btop and Dunst among them).

### Steps to reproduce

1. `(pkgs.formats.toml {}).generate "some-name" {value="string";}`
2. `value = 'string'`

### Expected behaviour

`value = "string"`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Full example: `dunstrc` from the last Sunday's Nixpkgs and from today

```diff
$ diff -u /nix/var/nix/profiles/system-{175,176}-link/etc/xdg/dunst/dunstrc
--- /nix/var/nix/profiles/system-175-link/etc/xdg/dunst/dunstrc 1970-01-01 03:00:01.000000000 +0300
+++ /nix/var/nix/profiles/system-176-link/etc/xdg/dunst/dunstrc 1970-01-01 03:00:01.000000000 +0300
@@ -1,10 +1,10 @@
 [global]
 enable_recursive_icon_lookup = true
-font = "monospace 9"
+font = 'monospace 9'
 frame_width = 2
-icon_theme = "Papirus"
+icon_theme = 'Papirus'
 idle_threshold = 60
 max_icon_size = 64
-offset = "(0,40)"
-origin = "top-center"
+offset = '(0,40)'
+origin = 'top-center'
 width = 350
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.24, NixOS, 26.05 (Yarara), 26.05.20260422.0726a0e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/75bkaivfbwq3x8cs7155hag7hs1chjcx-source`



### Notify maintainers

@zimbatm @phaer 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/513610

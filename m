From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gomuks-web
Date: Thu, 25 Jun 2026 19:35:32 +0000
Message-ID: <535372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535372
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix build nixpkgs/master#gomuks-web

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/332439638/nixlog/4

### Relevant log output

```console
Building subPackage ./cmd/gomuks
go: downloading github.com/chzyer/readline v1.5.1
go: downloading maunium.net/go/mauflag v1.0.0
go: downloading github.com/mattn/go-sqlite3 v1.14.45
go: downloading golang.org/x/sys v0.46.0
go: downloading go.mau.fi/webp v0.3.0
go: downloading github.com/strukturag/libheif v1.21.2
go: downloading github.com/coreos/go-systemd/v22 v22.7.0
# github.com/strukturag/libheif/go/heif
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:516:63: cannot use uint32(compression) (value of type uint32) as _Ctype_heif_compression_format value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:717:58: cannot use uint32(colorspace) (value of type uint32) as _Ctype_heif_colorspace value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:717:78: cannot use uint32(chroma) (value of type uint32) as _Ctype_heif_chroma value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:738:53: cannot use uint32(colorspace) (value of type uint32) as _Ctype_heif_colorspace value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:738:73: cannot use uint32(chroma) (value of type uint32) as _Ctype_heif_chroma value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:761:45: cannot use uint32(channel) (value of type uint32) as _Ctype_heif_channel value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:767:46: cannot use uint32(channel) (value of type uint32) as _Ctype_heif_channel value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:773:54: cannot use uint32(channel) (value of type uint32) as _Ctype_heif_channel value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:779:60: cannot use uint32(channel) (value of type uint32) as _Ctype_heif_channel value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:1167:47: cannot use uint32(channel) (value of type uint32) as _Ctype_heif_channel value in variable declaration
../go/pkg/mod/github.com/strukturag/libheif@v1.21.2/go/heif/heif.go:1167:47: too many errors
```

### Additional context

Failing since the staging-next merge. Maybe a new Go version which is incompatible?

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.0.13, NixOS, 26.11 (Zokor), 26.11.20260625.4b1e623`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev-pre20260624-dev_071b810
System type: aarch64-linux
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yuka/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yuka/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yuka/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yuka/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/h69kv3qxzrij8c4hqh8mwk9x0bigscqp-lix-2.96.0-dev-pre20260624-dev_071b810/share`
 - nixpkgs: `/nix/store/xcwbhjgwq0sdv9wnvcrp6mx6dqvlcv95-source`


### Notify maintainers

@katjakwast 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535372

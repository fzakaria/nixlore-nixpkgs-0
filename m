From: "ldare373" <ldare373@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: immich.geodata: Frequent hash mismatches
Date: Fri, 15 Aug 2025 00:05:48 +0000
Message-ID: <433846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433846
X-GitHub-Login: ldare373
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug


`immich.geodata` needs to fetch three different files at [download.geonames.org/export/dump](https://download.geonames.org/export/dump), via the Wayback Machine for reproducibility. Currently, only one timestamp is stored, assuming that there is a snapshot available for all three at that time; However, this is not always the case. When a snapshot is not available for a resource at the given timestamp, the Wayback Machine redirects to the latest snapshot for that resource, which may contain different data. When this happens, builds fail with a hash mismatch.
#433721 #433024 #386396 

### Steps to reproduce

Success of building the packages varies depending on Wayback Machine snapshot availability of the three files.
```sh
nix build nixpkgs#immich.geodata
```

### Expected behaviour

A reliably successful build

### Additional context

Using separate timestamps for each file may be enough to solve the issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11, NixOS, 25.11 (Xantusia), 25.11.20250809.85dbfc7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/c39q7pww80997lz0fyqxpvsr29q6f7ld-source`

### Notify maintainers

@dotlambda @jvanbruegge @Scrumplex @titaniumtown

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
GitHub: https://github.com/NixOS/nixpkgs/issues/433846

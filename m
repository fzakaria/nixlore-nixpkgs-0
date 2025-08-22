From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Fri, 22 Aug 2025 20:04:01 +0000
Message-ID: <435964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Context

`fetchFromSavannah` is a fetcher which interpolates its arguments into a URL to be used by `fetchzip` to download a CGit snapshot from GNU Savannah's cgit instance.

Most Savannah and GNU software is available through archive mirrors which are enumerated in nixpkgs via `"mirror://"` and is used for the majority of GNU/Savannah packages in nixpkgs and in other distributions.

I also updated the link for the savannah fetcher in #427024

### The Issue
Doing a naive grep of the nixpkgs source checkout, `fetchFromSavannah` is only used in a total of 5 packages. With single digit usage and no discernible tests, keeping `fetchFromSavannah` becomes a maintenance burden when it can easily be removed.

Also, CGit offers snapshot support, but it is optional and is not a API interface. Considering that GNU expects distributions to download from their release mirrors, we can't rely on CGit in the same way one can rely on Gitea/GitLab/GitHub.

### The Solution
Replace each usage of `fetchFromSavannah` with either a `fetchurl` mirror or a `fetchgit` call and adjust as needed.

#### Packages changed
Tracking PRs:

- emacs: #436020
- gnucap: #436021
- mescc-tools: #436013
- grub: #436012
- ruby: #436023

#### Deprecation notice
I decided not to remove `fetchFromSavannah` completely but to instead deprecate via `lib.warn` and remove its entry from fetchers documentation to account for downstream use since `fetchFromSavannah` was in nixpkgs for a long time, it should be removed in the subsequent release of nixpkgs though, downstreams that use the savannah fetcher can just re-implement the string interpolating function downstream.

So far I know emacs-overlay does use the savannah fetcher and `nix-update` has a savannah update codepath (that haphazardly works)
``` nix
{
  lib,
  repoRevToNameMaybe,
  fetchzip,
}:

lib.makeOverridable (
  # cgit example, snapshot support is optional in cgit
  {
    repo,
    rev,
    name ? repoRevToNameMaybe repo rev "savannah",
    ... # For hash agility
  }@args:
  fetchzip (
    {
      inherit name;
      url =
        let
          repo' = lib.last (lib.strings.splitString "/" repo); # support repo like emacs/elpa
        in
        "https://cgit.git.savannah.gnu.org/cgit/${repo}.git/snapshot/${repo'}-${rev}.tar.gz";
      meta.homepage = "https://cgit.git.savannah.gnu.org/cgit/${repo}.git/";
      passthru.gitRepoUrl = "https://cgit.git.savannah.gnu.org/git/${repo}.git";
    }
    // removeAttrs args [
      "repo"
      "rev"
    ]
  )
  // {
    inherit rev;
  }
)
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/435964
base-commit: e9646b4abfa20601a6058ab197cc0dba2eca2ead

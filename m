From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?doomseeker:_`doomseeker.version`_doesn=E2=80=99t_follow_the_gui?= =?utf-8?q?delines_for_`version`_attributes?=
Date: Fri, 01 Aug 2025 11:15:09 +0000
Message-ID: <430086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430086
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

[`pkgs/README.md` says:](https://github.com/NixOS/nixpkgs/blob/02cba078ce3c0f317bd016acf5f72053cddb6766/pkgs/README.md#versioning)

> These are the guidelines the `version` attribute of a package:
>
> - It _must_ start with a digit.
>   This is required for backwards-compatibility with [how `nix-env` parses derivation names](https://nix.dev/manual/nix/latest/command-ref/nix-env#selectors).
>
>   Example: `"0.3.1rc2"` or `"0-unstable-1970-01-01"`
>
> - If a package is a commit from a repository without a version assigned, then the `version` attribute _should_ be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit.
>   The date _must_ be in `"YYYY-MM-DD"` format.
>
>   Example: Given a project had its latest releases `2.2` in November 2021 and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.
>
> - If a project has no suitable preceding releases - e.g., no versions at all, or an incompatible versioning or tagging scheme - then the latest upstream version in the above schema should be `0`.
>
>   Example: Given a project that has no tags or released versions at all, or applies versionless tags like `latest` or `YYYY-MM-DD-Build`, a commit authored on March 15, 2022 would have `version = "0-unstable-2022-03-15"`.

Based on those guidelines, I would expect that `doomseeker.version` would either be set to the version number used by a stable release of Doomseeker or be set to something that ends with `-unstable-YYYY-MM-DD`, but `doomseeker.version` doesn’t do either of those things at the moment.

### Steps to reproduce

1. Create a file named `doomseeker-version.nix` that contains this Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "229800a645d18e067b4cefa633f8abd5b630eca5";
      nixpkgsTarball = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "1hha672gz9k0z32dnxrcdqqh24a0i56syl9skkswip2b3vmz0vbp";
      };
      pkgs = import nixpkgsTarball { };
    in
    pkgs.doomseeker.version
    ```
2. Print Doomseeker’s `version` attribute by running this command:

    ```bash
    nix-instantiate --eval <path to doomseeker-version.nix>
    ```
3. Go to [Doomseeker’s download page](https://doomseeker.drdteam.org/download.php).

4. Look at the version number for the current version of Doomseeker and look at the version numbers for old versions of Doomseeker. Verify that there aren’t any version numbers that match the one that was printed in step 2.

5. Look at the version number that was printed in step 2. Verify that it does not end with `-unstable-YYYY-MM-DD`.

### Expected behaviour

The version number should either match an upstream Doomseeker version number or it should end with `-unstable-YYYY-MM-DD`

### Screenshots

_No response_

### Relevant log output
```console
$ nix-instantiate --eval doomseeker-version.nix
"2023-08-09"
$
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11, NixOS, 25.05 (Warbler), 25.05.805977.88983d4b665f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/fw0ra797qv90xhr2033xbjlxv0520zaw-nixos-25.05/nixos`

### Notify maintainers

Unfortunately, `doomseeker` doesn’t have any maintainers at the moment. That being said (if you ignore treewide and section-wide commits), @souxd, @AndersonTorres and @bhipple were the last three people to touch the `doomseeker` package.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/430086

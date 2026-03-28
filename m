From: "datosh" <datosh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kanidm: mergePaths incorrectly filters out paths if one is prefix of another
Date: Sat, 28 Mar 2026 16:13:45 +0000
Message-ID: <504402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504402
X-GitHub-Login: datosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The mergePaths function in nixos/modules/services/security/kanidm.nix is intended to deduplicate BindReadOnlyPaths by removing redundant subpaths. However, it uses lib.hasPrefix on stringified paths without considering slash specially. This causes paths that are string prefixes (e.g., grafana and grafana-token) to be incorrectly collapsed, leading to "No such file or directory" errors in the systemd sandbox.

### Steps to reproduce
```nix
let
  lib = (import <nixpkgs> { }).lib;

  # This is the EXACT logic from nixpkgs/nixos/modules/services/security/kanidm.nix
  hasPrefixInList =
    list: newPath: lib.any (path: lib.hasPrefix (toString path) (toString newPath)) list;
  mergePaths = lib.foldl' (
    merged: newPath:
    let
      # If the new path is a prefix to some existing path, we need to filter it out
      filteredPaths = lib.filter (p: !lib.hasPrefix (toString newPath) (toString p)) merged;
      # If a prefix of the new path is already in the list, do not add it
      filteredNew = lib.optional (!hasPrefixInList filteredPaths newPath) newPath;
    in
    filteredPaths ++ filteredNew
  ) [ ];

  # Test vectors from our setup
  testPaths = [
    "/run/secrets/kanidm/oauth/grafana"
    "/run/secrets/kanidm/oauth/grafana-token"
  ];

  result = mergePaths testPaths;
in
{
  input = testPaths;
  output = result;
  bugConfirmed = (lib.length result) == 1;
}
```
### Expected behaviour

Both secrets should be mounted correctly.

### Screenshots

_No response_

### Relevant log output
```console
yha6c55pwxw42iny6gbkc72xdp1gga8c-post-start[530699]: Error:
yha6c55pwxw42iny6gbkc72xdp1gga8c-post-start[530699]:    0: failed to read "/run/secrets/kanidm/oauth/grafana-token"
yha6c55pwxw42iny6gbkc72xdp1gga8c-post-start[530699]:    1: No such file or directory (os error 2)
yha6c55pwxw42iny6gbkc72xdp1gga8c-post-start[530699]: Location:
yha6c55pwxw42iny6gbkc72xdp1gga8c-post-start[530699]:    src/client.rs:409
yha6c55pwxw42iny6gbkc72xdp1gga8c-post-start[530699]: Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
yha6c55pwxw42iny6gbkc72xdp1gga8c-post-start[530699]: Run with RUST_BACKTRACE=full to include source snippets.
```
### Additional context

_No response_

### System metadata

› nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.19, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`

### Notify maintainers

@adamcstephens
@Flakebi
@oddlama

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
GitHub: https://github.com/NixOS/nixpkgs/issues/504402

From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: svt-av1
Date: Wed, 27 Aug 2025 12:39:51 +0000
Message-ID: <437500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437500
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

* Build `svt-av1` with binary caches disabled
* Get an error (see below)
```
trying https://gitlab.com/AOMediaCodec/SVT-AV1/-/commit/ec699561b51f3204e2df6d4c2578eea1f7bd52be.patch?full_index=1
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1004    0  1004    0     0    946      0 --:--:--  0:00:01 --:--:--   947
error: hash mismatch in fixed-output derivation '/nix/store/gr4s854myimg3720p0qga9xpfra76xs6-ec699561b51f3204e2df6d4c2578eea1f7bd52be.patch?full_index=1.drv':
         specified: sha256-QVdvqWWT5tlNKBX9pQJwWgaOq+wNkYiBJTSeytRxrwo=
            got:    sha256-Y3DpWXfdEsXSzz9yhtvKUpvkwAsY1lYIP8daEgho5Gs=
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

The error occurs in `patches`, which Hydra doesn't try to rebuild/refetch

### Relevant log output

```console
trying https://gitlab.com/AOMediaCodec/SVT-AV1/-/commit/ec699561b51f3204e2df6d4c2578eea1f7bd52be.patch?full_index=1
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1004    0  1004    0     0    946      0 --:--:--  0:00:01 --:--:--   947
error: hash mismatch in fixed-output derivation '/nix/store/gr4s854myimg3720p0qga9xpfra76xs6-ec699561b51f3204e2df6d4c2578eea1f7bd52be.patch?full_index=1.drv':
         specified: sha256-QVdvqWWT5tlNKBX9pQJwWgaOq+wNkYiBJTSeytRxrwo=
            got:    sha256-Y3DpWXfdEsXSzz9yhtvKUpvkwAsY1lYIP8daEgho5Gs=
```

### Additional context

This is the diff between the hashed and the actual file:
```
@@ -1,5 +1,5 @@
 diff --git a/cmake/cpuinfo.cmake b/cmake/cpuinfo.cmake
-index acb728f77..80aa84bc0 100644
+index acb728f771..80aa84bc0e 100644
 --- a/cmake/cpuinfo.cmake
 +++ b/cmake/cpuinfo.cmake
 @@ -32,7 +32,7 @@
```

Looks like GitLab changed their patch output format. This could probably be made more reproducible through better patch postprocessing, e.g. shortening the commit hashes in the `index` lines down to a uniform length, or getting rid of the `index` lines altogether.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0-8-amd64, Ubuntu, 20.04.6 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.16.1`
 - nixpkgs: `/nixpkgs`

### Notify maintainers

Will do.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437500

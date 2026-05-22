From: "behrangsa" <behrangsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenCode: libstdc++.so.6: cannot open shared object file: No such file or directory failed to load watcher binding
Date: Fri, 22 May 2026 07:58:40 +0000
Message-ID: <522943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522943
X-GitHub-Login: behrangsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When I install OpenCode from the unstable channel via `/etc/nixos/configuration.nix`, some features don't work and ocassionally hang OpenCode.

The root cause systems to be:

```
ERROR service=file.watcher error=libstdc++.so.6: cannot open shared object file: No such file or directory failed to load watcher binding
```

Which in turns causes:

```
cleanup failed
WARN service=default error=Operation timed out after 5000ms worker shutdown failed
```

In almost all non-trivial, long-running sessions.

## Technical Details

- **Package:** `opencode-1.14.48` (from nixpkgs)
- **System:** NixOS
- **Install path:** `/nix/store/adhmlwly47k01kpsxi1i4k2vrc3w0129-opencode-1.14.48`



### Steps to reproduce

1. Install OpenCode
2. Create a new project
3. Start OpenCode
4. Use DeepSeek V4 Flash
5. Write a prompt to perform something lengthy that involves tool calls
6. Modify some files outside OpenCode

### Expected behaviour

1. Sessions not hanging
2. No _error=libstdc++.so.6: cannot open shared object file: No such file or directory failed to load watcher binding_ errors

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.90, NixOS, 25.11 (Xantusia), 25.11.11112.687f05a9184c`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.5`
- channels(root): `"nixos-25.11, nixos-unstable"`
- nixpkgs: `/nix/store/6b0lbi34dkg4nrxza7ycppr037w7yi6w-nixos-25.11/nixos`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/522943

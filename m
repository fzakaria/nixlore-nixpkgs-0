From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-webui: doesn't work anymore
Date: Sat, 02 Aug 2025 18:27:45 +0000
Message-ID: <430433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430433
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I used Open WebUI since a while

I used to use the package from the unstable channel because the project move fast

Until [the version `0.6.16`](https://github.com/NixOS/nixpkgs/blob/17f6bd177404d6d43017595c5264756764444ab8/pkgs/by-name/op/open-webui/package.nix#L12) everything was great

Starting from [the version `0.6.18`](https://github.com/NixOS/nixpkgs/blob/94def634a20494ee057c76998843c015909d6311/pkgs/by-name/op/open-webui/package.nix#L12), it ask me to create an account

I rollbacked to `0.6.16`, it seems to have removed all my data, configuration, conversation history, downloaded models... everything 😢 

### Steps to reproduce

1. use Open WebUI `0.6.16`

   ```nix
   {
     services.open-webui.enable = true;
     services.open-webui.package = # package 0.6.16
   }
   ```

2. upgrade Open WebUI to `0.6.18`
3. open logs `journalctl --follow --pager-end --unit open-webui.service`
4. see the error

### Expected behaviour

Open WebUI should works

### Screenshots

_No response_

### Relevant log output

```console
| ERROR    | open_webui.routers.auths:signup:665 - Signup error: (sqlite3.OperationalError) attempt to write a readonly database
```

### Additional context

_No response_

### System metadata


- system: `"x86_64-linux"`
- host os: `Linux 6.12.40, NixOS, 25.05 (Warbler), 25.05.20250801.59e6964`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.4`
- nixpkgs: `/nix/store/086lky2c6izqghqcslgwdjmgc9jkshg0-source`

### Notify maintainers

@drupol 
@shivaraj-bh 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/430433

From: "megabyte6" <megabyte6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/llama-cpp: default port changed in upstream
Date: Wed, 09 Dec 2026 23:17:44 +0000
Message-ID: <600088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600088
X-GitHub-Login: megabyte6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Back on October 9th, llama.cpp [changed their default port](https://github.com/ggml-org/llama.cpp/pull/30159) from `8080` (which is quite commonly used in dev environments) to `9931`. We should follow upstream and also update [the default](https://github.com/NixOS/nixpkgs/blob/f13cc2263db2091fb4650f8029eb334455cbde33/nixos/modules/services/misc/llama-cpp.nix#L62) to match. The current configuration appears to pass the port to llama.cpp so it is still preferring port `8080` by "default".

### Steps to reproduce

1. Configure the [`llama-cpp` NixOS module](https://wiki.nixos.org/wiki/Llama-cpp)
2. Rebuild your configuration
3. Either visit http://127.0.0.1:8080 or run `systemctl status llama-cpp.service` and observe the line "listening on http://127.0.0.1:8080"

### Expected behaviour

The current version of llama.cpp (version 1.1.1 as of writing) should be using port `9931` by default as mentioned in the description above.

### Screenshots

_No response_

### Relevant log output

```console
Dec 09 15:54:25 vivobook-pro-15 llama-server[1534]: 0.00.796.368 I srv  server_on_li: listening on http://127.0.0.1:8080
```

### Additional context

_No response_

### System metadata

this path will be fetched (16.7 KiB download, 60.0 KiB unpacked):
  /nix/store/g0h36d9yyqhniv9g9h6wawb6ykgg88kr-stdenv-linux
copying path '/nix/store/g0h36d9yyqhniv9g9h6wawb6ykgg88kr-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11.20261205.c8885d2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.05, unstable"`
 - nixpkgs: `/nix/store/hx8qj97m40b0dr5vh1531f6gd7a9q451-source`

### Notify maintainers

@azahi @newAM 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600088

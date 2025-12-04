From: "zzzealed" <zzzealed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nitter: Failed to set up credentials: Protocol error
Date: Thu, 04 Dec 2025 00:31:43 +0000
Message-ID: <467660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467660
X-GitHub-Login: zzzealed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Nitter service fails to start with errors:
```
dec 04 01:22:06 server-nixos systemd[1]: nitter.service: Control process exited, code=exited, status=243/CREDENTIALS
dec 04 01:22:06 server-nixos systemd[1]: nitter.service: Failed with result 'exit-code'.
dec 04 01:22:06 server-nixos systemd[1]: Failed to start Nitter (An alternative Twitter front-end).
dec 04 01:22:11 server-nixos systemd[1]: nitter.service: Scheduled restart job, restart counter is at 32.
dec 04 01:22:11 server-nixos systemd[1]: Starting Nitter (An alternative Twitter front-end)...
dec 04 01:22:11 server-nixos (prestart)[2497409]: nitter.service: Failed to set up credentials: Protocol error
dec 04 01:22:11 server-nixos (prestart)[2497409]: nitter.service: Failed at step CREDENTIALS spawning /nix/store/i5lyd8bdm74gglj7la1y3dvx53kkqkb9-nitter-prestart: Protocol error
```

### Steps to reproduce

Use module like:
```nix
{
  services.nitter = {
    enable = true;
    server.port = 7087;
}
```

### Expected behaviour

Service starts without errors that prevent it from running

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I tried with options:
```nix
    server.https = true;
    settings = {
      config.hmacKey = "test";
    };
```
but it didn't change anything.

If there's some option I'm meant to be using when deploying this service, please let me know.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251130.8bb5646`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/dgp9wmspgm6zhl66f0c81rvg3v7wwbsb-source`



### Notify maintainers

@erdnaxe @Infinidoge 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467660

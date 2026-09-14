From: "marcv81" <marcv81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencode: server error after sending prompt
Date: Mon, 14 Sep 2026 14:49:41 +0000
Message-ID: <563241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563241
X-GitHub-Login: marcv81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

nixpkgs-unstable @ 02f5696b0e6097e589076d886b317b83ff0437d7

### Describe the bug

When running opencode and sending a prompt, I immediately get a server error message (pop up in the top right corner of the screen). My prompt is not processed. The exact message is as follows.

```
Failed to send prompt
Unexpected server error. Check server logs for details.
```

Restarting the server didn't fix the issue. Neither did removing the opencode cache. Removing plugins and providers/models from my opencode config didn't help either. The problems happens with every model I tried (Big Pickle and a self-hosted model).

I didn't find anything useful in the logs. I am not exactly sure what to look for, and I would be happy to provide additional info if someone can point me in the right direction.

I thought https://github.com/NixOS/nixpkgs/commit/2b7f86f5491a259117d1da71bed7d24c5dfd87fe was the problem, but it is not. My apologies @GaetanLepage 🙏 

I bisected and the commit https://github.com/NixOS/nixpkgs/commit/0feb034e39726923afd562a04edcb8810b25a2c6 introduces the issue: opencode works well with the previous commit, but not from that commit onward. It makes sense as opencode depends on bun. cc @adamcstephens 

### Steps to reproduce

My home-manager config: https://github.com/marcv81/home-manager @ `1665f259483f7c0f857478dce5c2c52274104bf8`.

### Expected behaviour

opencode processes prompts without any error.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0-31-generic, Ubuntu, 26.04 (Resolute Raccoon), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/1w9ks0pax95r7lvd9djf9gqxrw7jzgqp-nixpkgs/nixpkgs`

### Notify maintainers

opencode: @delafthi @DuskyElf @graham33 @superherointj
bun: @DAlperin @06kellyjac @thilobillerbeck @cdmistman @diogomdp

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
GitHub: https://github.com/NixOS/nixpkgs/issues/563241

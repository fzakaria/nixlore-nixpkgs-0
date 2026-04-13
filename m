From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zed-editor,mistral-vibe: when clicking "Register your API Key": SyntaxError: invalid syntax
Date: Mon, 13 Apr 2026 20:07:18 +0000
Message-ID: <509706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509706
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

It appears as if Mistral Vibe's `vibe-acp` tries to execute itself (`vibe-acp`) as if it was Python, but fails, because it is actually a shell script.  Or maybe the Mistrai Vibe ACP agent server constructs a command to be executed by Zed that tries to invoke `python vibe-acp`, or similar.

### Steps to reproduce

Generate Zed's `settings.json` using Nix:
```nix
{ lib, pkgs, ... }:
{
 agent_servers = {
    "Mistral Vibe" = {
      type = "custom";
      command = lib.getExe' pkgs.mistral-vibe "vibe-acp";
      args = [ ];
      env = { };
    };
  };
}
```

This results in a `settings.json` like:
```json
  "agent_servers": {
    "My Agent": {
      "args": [],
      "command": "/nix/store/15skwab41ixr8551wj32d48svi9x6mqc-mistral-vibe-2.7.3/bin/vibe-acp",
      "env": {},
      "type": "custom"
    }
  }
```

1. Start Zed
2. Notice that the right pane shows "Authenticate to Mistral Vibe", "Missing API key for Mistral provider.", with a button "Register your API Key"
3. Click that button
4. See a terminal-like pane pop up with content:
```
  File "/nix/store/15skwab41ixr8551wj32d48svi9x6mqc-mistral-vibe-2.7.3/bin/vibe-acp", line 2    PATH=${PATH:+':'$PATH':'}
         ^
SyntaxError: invalid syntax
```

### Expected behaviour

No `SyntaxError`, Zed can execute `vibe-acp`.

### Screenshots

_No response_

### Relevant log output

```console
`tail -f ~/.local/share/zed/logs/Zed.log` does not log anything when I click the button.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.11, NixOS, 26.05 (Yarara), 26.05.20260409.4c1018d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/anvdcc2arw7kqrvwnidvhw6ypkkvws68-source`

### Notify maintainers

@GaetanLepage @niklaskorz @shikanime @mana-byte

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509706

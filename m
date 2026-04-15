From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: claude-agent-acp: Use CLAUDE_CODE_EXECUTABLE
Date: Wed, 15 Apr 2026 22:40:11 +0000
Message-ID: <510435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510435
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`claude-agent-acp` supports specifying the path to the `claude` binary through `CLAUDE_CODE_EXECUTABLE`, see https://github.com/agentclientprotocol/claude-agent-acp/blob/3c98d7619767bec97c22501b05f097c9e2c2e3bc/src/acp-agent.ts#L1493-L1500

This is also explained in the Claude Agent TypeScript SDK documentation:

Property | Type | Default | Description
---------|------|---------|------------
pathToClaudeCodeExecutable | string | Uses built-in executable | Path to Claude Code executable

(https://code.claude.com/docs/en/agent-sdk/typescript#options)

It would be nice if nixpkgs' `claude-agent-acp` could wrap its binary to set `CLAUDE_CODE_EXECUTABLE = lib.getExe pkgs.claude-code`.

### Steps to reproduce

Start a Claude Agent session in Zed and get it to start the actual Claude Code in a terminal pane (e.g. when you do not have Claude authenticated). See that Claude in the Zed terminal says it's version 2.1.71, while executing `claude` executed in a regular terminal says it is version 2.1.92.

"Claude Agent" in my Zed is configured as (excerpt):
```nix
{ lib, pkgs, ... }:
{
  agent_servers = {
    "Claude Code" = {
      type = "custom";
      command = lib.getExe pkgs.claude-agent-acp;
      args = [ ];
      env = { };
    };
  };
}
```

(I did not install it from the ACP registry built into Zed.)

### Expected behaviour

`claude-agent-acp` uses the `claude` binary installed by Nix.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.11-200.fc43.x86_64, Fedora Linux, 43 (KDE Plasma Desktop Edition), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `not found`

### Notify maintainers

@storopoli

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
GitHub: https://github.com/NixOS/nixpkgs/issues/510435

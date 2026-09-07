From: "clintonmead" <clintonmead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode : Syntax highlighting broken for all languages
Date: Mon, 07 Sep 2026 05:59:15 +0000
Message-ID: <560776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560776
X-GitHub-Login: clintonmead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

In VSCode version 1.136.1, syntax highlighting is broken for all languages that I've tested.

This error pops up in the console logs:

```
log.ts:117   ERR [ChatSessionsService] Failed to resolve sessions for provider copilotcli TypeError: Cannot read properties of undefined (reading 'header')
log.ts:117   ERR [ChatSessionsService] Failed to resolve sessions for provider copilotcli TypeError: Cannot read properties of undefined (reading 'header')
log.ts:117  WARN [RemoteAgentHostProtocol] Request 189 failed: 
{code: -32603, message: 'Error: Unable to resolve @github/copilot CLI path.…latform/agentHost/node/agentHostMain.js:662:50439'}
textMateTokenizationFeatureImpl.ts:411 
 GET vscode-file://vscode-app/nix/store/6k893w0nknvzhn3azn1kzgnh6rha2a79-vscode-…esources/app/node_modules.asar.unpacked/vscode-oniguruma/release/onig.wasm net::ERR_FILE_NOT_FOUND
```

This vibe coded `postPatch` seems to fix it:

```
  vscode = pkgs.vscode.overrideAttrs (old: {
    postPatch = old.postPatch + ''
      rm -rf "resources/app/node_modules.asar.unpacked"
      ln -rs "resources/app/node_modules" "resources/app/node_modules.asar.unpacked"
    '';
  });
```


### Steps to reproduce

Open VSCode.

No syntax highlighting.

Sad. 

### Expected behaviour

Syntax highlighting.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.05 (Yarara), 26.05.20260905.6713828`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.22.3) 2.35.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/z4wkdlk69gck09s64a8ghpn6h7bxhkyy-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/560776

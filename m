From: "alvaroaleman" <alvaroaleman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: claude-code: Constant timeouts
Date: Mon, 20 Oct 2025 19:12:24 +0000
Message-ID: <453955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453955
X-GitHub-Login: alvaroaleman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Using claude code from nixpkgs causes constant timeouts. This doesn't seem specific to any recent change, I am observing this behavior since at least a month but it only now occured to me to check if non-nix claude code has that issue as well, which it does not. OS is Fedora 43 workstation.

This makes claude code unbearably slow, regularly retrying which uses exponential backoff and sometimes even unable to getting a response at all within the 10 retries it gives itself.

In the TUI, it looks like this, debug logs are attached at the end
```
● Read(REDACTED)
  ⎿  Read REDACTED lines
  ⎿  Request timed out.
     Retrying in 2 seconds… (attempt 4/10)
```

### Steps to reproduce

Install claude-code through nixpkgs on a fedora 43 machine

### Expected behaviour

No timeouts, just like when installing it through npm

### Screenshots

_No response_

### Relevant log output

```console
[DEBUG] console.log: [log_5c9fd6] connection timed out - retrying, 1 attempts remaining
[DEBUG] console.log: [log_5c9fd6] connection timed out (retrying, 1 attempts remaining) {
  url: 'https://api.anthropic.com/v1/messages/count_tokens?beta=true',
  durationMs: 10407,
  message: 'fetch failed'
}
[DEBUG] console.log: [log_680988] sending request {
  method: 'post',
  url: 'https://api.anthropic.com/v1/messages/count_tokens?beta=true',
  options: {
    method: 'post',
    path: '/v1/messages/count_tokens?beta=true',
    body: {
      model: 'claude-sonnet-4-5-20250929',
      messages: [Array],
      tools: []
    }
  },
  headers: {
    accept: 'application/json',
    'anthropic-beta': 'claude-code-20250219,interleaved-thinking-2025-05-14,fine-grained-tool-streaming-2025-05-14,token-counting-2024-11-01',
    'anthropic-dangerous-direct-browser-access': 'true',
    'anthropic-version': '2023-06-01',
    'content-type': 'application/json',
    'user-agent': 'claude-cli/2.0.17 (external, cli)',
    'x-api-key': '***',
    'x-app': 'cli',
    'x-stainless-arch': 'x64',
    'x-stainless-lang': 'js',
    'x-stainless-os': 'Linux',
    'x-stainless-package-version': '0.60.0',
    'x-stainless-retry-count': '1',
    'x-stainless-runtime': 'node',
    'x-stainless-runtime-version': 'v22.19.0'
  },
  retryOf: 'log_5c9fd6'
}
[DEBUG] console.log: [log_680988] connection timed out - error; no more retries left
[DEBUG] console.log: [log_680988] connection timed out (error; no more retries left) {
  url: 'https://api.anthropic.com/v1/messages/count_tokens?beta=true',
  durationMs: 10008,
  message: 'fetch failed',
  retryOf: 'log_5c9fd6'
}
[ERROR] Error: Error: Request timed out.
    at hS.makeRequest (file:///nix/store/fm02d2ypjy0ynb3hhvhlzdyixmdx6aby-claude-code-2.0.17/lib/node_modules/@anthropic-ai/claude-code/cli.js:356:4439)
    at processTicksAndRejections (node:internal/process/task_queues:105:5)
    at runNextTicks (node:internal/process/task_queues:69:3)
    at process.processImmediate (node:internal/timers:453:9)
    at async UX1 (file:///nix/store/fm02d2ypjy0ynb3hhvhlzdyixmdx6aby-claude-code-2.0.17/lib/node_modules/@anthropic-ai/claude-code/cli.js:1275:8784)
    at async KLQ (file:///nix/store/fm02d2ypjy0ynb3hhvhlzdyixmdx6aby-claude-code-2.0.17/lib/node_modules/@anthropic-ai/claude-code/cli.js:3258:1687)
    at async Object.call (file:///nix/store/fm02d2ypjy0ynb3hhvhlzdyixmdx6aby-claude-code-2.0.17/lib/node_modules/@anthropic-ai/claude-code/cli.js:3267:949)
    at async zq (file:///nix/store/fm02d2ypjy0ynb3hhvhlzdyixmdx6aby-claude-code-2.0.17/lib/node_modules/@anthropic-ai/claude-code/cli.js:724:1115)
    at async file:///nix/store/fm02d2ypjy0ynb3hhvhlzdyixmdx6aby-claude-code-2.0.17/lib/node_modules/@anthropic-ai/claude-code/cli.js:3267:6567
    at async Promise.all (index 0)
```

### Additional context

_No response_

### System metadata

$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.1-300.fc43.x86_64, Fedora Linux, 43 (Workstation Edition), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.1`
 - nixpkgs: `/nix/store/6h0sni7pw7gglk3cdml8zmbms1d5k3fq-source`

### Notify maintainers


@malob @markus1189 @omarjatoi @xiaoxiangmoe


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
GitHub: https://github.com/NixOS/nixpkgs/issues/453955

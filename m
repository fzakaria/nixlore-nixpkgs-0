From: "ciferkey" <ciferkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: Constant timeouts
Date: Sun, 11 Jan 2026 17:13:23 +0000
Message-ID: <453955.c3735079147@nixpkgs.nixlore.dev>
In-Reply-To: <453955@nixpkgs.nixlore.dev>
References: <453955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453955#issuecomment-3735079147
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also been getting constant timeouts. @markus1189 if I run those commands with my nix store path I still timeout.

My claude debug logs shows a lot of:
```
2026-01-11T16:52:50.768Z [ERROR] Error streaming, falling back to non-streaming mode: Request timed out.
2026-01-11T16:52:57.856Z [ERROR] Error: Error: 1P event logging: 1 events failed to export
    at yp1.queueFailedEvents (file:///nix/store/vmmvfrvjnhyip979rfbr3h21sickgh3a-claude-code-2.0.76/lib/node_modules/@anthropic-ai/claude-code/cli.js:240:39698)
    at yp1.doExport (file:///nix/store/vmmvfrvjnhyip979rfbr3h21sickgh3a-claude-code-2.0.76/lib/node_modules/@anthropic-ai/claude-code/cli.js:240:38794)
    at runNextTicks (node:internal/process/task_queues:65:5)
    at listOnTimeout (node:internal/timers:549:9)
    at process.processTimers (node:internal/timers:523:7)
2026-01-11T16:52:57.856Z [ERROR] Error: Error: {"stack":"Error: Failed to export 1 events\n    at yp1.doExport (file:///nix/store/vmmvfrvjnhyip979rfbr3h21sickgh3a-claude-code-2.0.76/lib/node_modules/@anthropic-ai/claude-code/cli.js:240:38885)\n    at runNextTicks (node:internal/process/task_queues:65:5)\n    at listOnTimeout (node:internal/timers:549:9)\n    at process.processTimers (node:internal/timers:523:7)","message":"Failed to export 1 events","name":"Error"}
    at rK0.error (file:///nix/store/vmmvfrvjnhyip979rfbr3h21sickgh3a-claude-code-2.0.76/lib/node_modules/@anthropic-ai/claude-code/cli.js:1683:34862)
    at sm1.error (file:///nix/store/vmmvfrvjnhyip979rfbr3h21sickgh3a-claude-code-2.0.76/lib/node_modules/@anthropic-ai/claude-code/cli.js:239:33126)
    at file:///nix/store/vmmvfrvjnhyip979rfbr3h21sickgh3a-claude-code-2.0.76/lib/node_modules/@anthropic-ai/claude-code/cli.js:239:64151
    at ty8 (file:///nix/store/vmmvfrvjnhyip979rfbr3h21sickgh3a-claude-code-2.0.76/lib/node_modules/@anthropic-ai/claude-code/cli.js:239:64697)
    at file:///nix/store/vmmvfrvjnhyip979rfbr3h21sickgh3a-claude-code-2.0.76/lib/node_modules/@anthropic-ai/claude-code/cli.js:240:20245
    at runNextTicks (node:internal/process/task_queues:65:5)
    at listOnTimeout (node:internal/timers:549:9)
    at process.processTimers (node:internal/timers:523:7)
2026-01-11T16:53:01.335Z [ERROR] AxiosError: AxiosError: timeout of 5000ms exceeded
    at VU.<anonymous> (file:///nix/store/vmmvfrvjnhyip979rfbr3h21sickgh3a-claude-code-2.0.76/lib/node_modules/@anthropic-ai/claude-code/cli.js:57:10436)
    at VU.emit (node:events:519:28)
    at VU.emit (node:domain:489:12)
    at Timeout.<anonymous> (file:///nix/store/vmmvfrvjnhyip979rfbr3h21sickgh3a-claude-code-2.0.76/lib/node_modules/@anthropic-ai/claude-code/cli.js:56:5600)
    at listOnTimeout (node:internal/timers:588:17)
    at process.processTimers (node:internal/timers:523:7)
    at fzA.request (file:///nix/store/vmmvfrvjnhyip979rfbr3h21sickgh3a-claude-code-2.0.76/lib/node_modules/@anthropic-ai/claude-code/cli.js:59:2130)
    at runNextTicks (node:internal/process/task_queues:65:5)
    at listOnTimeout (node:internal/timers:549:9)
    at process.processTimers (node:internal/timers:523:7)
    at async zR0 (file:///nix/store/vmmvfrvjnhyip979rfbr3h21sickgh3a-claude-code-2.0.76/lib/node_modules/@anthropic-ai/claude-code/cli.js:4868:4053)
```

From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equibop: add libstdc++ to runtime path
Date: Sat, 14 Feb 2026 13:49:28 +0000
Message-ID: <490307.c3901940905@nixpkgs.nixlore.dev>
In-Reply-To: <490307@nixpkgs.nixlore.dev>
References: <490307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490307#issuecomment-3901940905
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you try again after pulling the latest changes in master branch?

Right, here are the results. I can still reproduce the aforementioned missing runtime library issue.
```
◄ 3s ◎ git pull upstream master                                                                                                                                                        □ nixpkgs △ 20:54
From github.com:NixOS/nixpkgs
 * branch                      master     -> FETCH_HEAD
Already up to date.

                                                                                                                                                                                                        
◄ 3s ◎ git log --oneline | head -1                                                                                                                                                     □ nixpkgs △ 20:54
efa71e0fe661 GNOME updates 2026-02-14 (#490335)

                                                                                                                                                                                                        
◎ nix build .#equibop                                                                                                                                                                  □ nixpkgs △ 20:54

                                                                                                                                                                                                        
◄ 19s ◎ ./result/bin/equibop                                                                                                                                                           □ nixpkgs △ 20:55
[Tray] Failed to load native StatusNotifierItem, falling back to Electron Tray: Error: libstdc++.so.6: cannot open shared object file: No such file or directory
    at process.func [as dlopen] (node:electron/js2c/node_init:2:2617)
    at Module._extensions..node (node:internal/modules/cjs/loader:1874:18)
    at Object.func [as .node] (node:electron/js2c/node_init:2:2844)
    at Module.load (node:internal/modules/cjs/loader:1448:32)
    at Module._load (node:internal/modules/cjs/loader:1270:12)
    at c._load (node:electron/js2c/node_init:2:17993)
    at TracingChannel.traceSync (node:diagnostics_channel:328:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:244:24)
    at Module.require (node:internal/modules/cjs/loader:1470:12)
    at require (node:internal/modules/helpers:147:16) {
  code: 'ERR_DLOPEN_FAILED'
}
Equibop v3.1.8
Enabled Chromium features: WaylandWindowDecorations
Disabled Chromium features: WinRetrieveSuggestionsOnlyOnDemand, HardwareMediaKeyHandling, MediaSessionService
[arRPC] arRPC-Bun v1.3.4
[arRPC > bridge] listening on 1337
[arRPC > websocket] 6463 in use!
[arRPC > websocket] listening on 6464
[arRPC > ipc] not available, trying again (attempt 1)
[arRPC > ipc] listening at /run/user/1000/discord-ipc-1
[arRPC > process] started
[arRPC > process] loaded detectable_fixes.json with 4 entries
[arRPC > process] built executable index with 11169 keys
[arRPC > process] database loaded with 21304 entries
[arRPC > bridge] client connected
Failed to load libvesktop: Error: libstdc++.so.6: cannot open shared object file: No such file or directory
    at process.func [as dlopen] (node:electron/js2c/node_init:2:2617)
    at Module._extensions..node (node:internal/modules/cjs/loader:1874:18)
    at Object.func [as .node] (node:electron/js2c/node_init:2:2844)
    at Module.load (node:internal/modules/cjs/loader:1448:32)
    at Module._load (node:internal/modules/cjs/loader:1270:12)
    at c._load (node:electron/js2c/node_init:2:17993)
    at TracingChannel.traceSync (node:diagnostics_channel:328:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:244:24)
    at Module.require (node:internal/modules/cjs/loader:1470:12)
    at require (node:internal/modules/helpers:147:16) {
  code: 'ERR_DLOPEN_FAILED'
}
(node:445856) UnhandledPromiseRejectionWarning: TypeError: Object has been destroyed
    at mc (VesktopMain:10:4836)
    at Kp (VesktopMain:10:9579)
    at App.<anonymous> (VesktopMain:104:11406)
    at App.emit (node:events:519:28)
    at App.<anonymous> (VesktopMain:102:14451)
    at App.emit (node:events:531:35)
(Use `electron --trace-warnings ...` to show where the warning was created)
(node:445856) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise whic)
[arRPC > bridge] client disconnected

       
```

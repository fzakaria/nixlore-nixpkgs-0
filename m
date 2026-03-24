From: "ghaif" <ghaif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencode-desktop : app freezes
Date: Tue, 24 Mar 2026 21:56:24 +0000
Message-ID: <503170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503170
X-GitHub-Login: ghaif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The app crashes after three actions.

### Steps to reproduce

1. desktop app launches normally
2. write and send a prompt.
3. It goes through.
4. Immediately after the app freezes

### Expected behaviour

The app should work normally.
Current workaround is: 
nix-shell -p gst_all_1.gstreamer gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good gst_all_1.gst-plugins-bad --run "OpenCode"

### Screenshots

_No response_

### Relevant log output

```console
Wayland session detected; using native Wayland first with X11 fallback (auto backend). Set OC_FORCE_X11=1 to force X11.
2026-03-23T17:33:29.982760Z INFO opencode_lib: Initializing app
2026-03-23T17:33:29.983268Z INFO opencode_lib: Spawning sidecar on http://127.0.0.1:45287/
2026-03-23T17:33:29.983294Z INFO opencode_lib::cli: Spawning sidecar port=45287
2026-03-23T17:33:30.209549Z INFO opencode_lib::cli: Loaded shell environment with -il shell="/run/current-system/sw/bin/zsh" env_count=116
2026-03-23T17:33:30.210180Z INFO opencode_lib::cli: No CLI installation found, skipping sync
2026-03-23T17:33:31.507210Z INFO sidecar: opencode_lib::cli: opencode server listening on http://127.0.0.1:45287/
2026-03-23T17:33:31.551254Z INFO opencode_lib::server: Server ready elapsed=1.341020866s
2026-03-23T17:33:31.551296Z INFO opencode_lib: Sidecar health check OK
2026-03-23T17:33:31.551315Z INFO opencode_lib: Loading task finished
2026-03-23T17:33:31.551339Z INFO opencode_lib: Loading done, completing initialisation
2026-03-23T17:33:33.048783Z INFO sidecar: opencode_lib::cli: ERROR 2026-03-23T17:33:33 +1934ms service=file.watcher error=libstdc++.so.6: cannot open shared object file: No such file or directory failed to load watcher binding
2026-03-23T17:33:48.407558Z INFO sidecar: opencode_lib::cli: ERROR 2026-03-23T17:33:48 +15359ms service=mcp clientName=web-search error=MCP error -32601: Method not found failed to get prompts
2026-03-23T17:33:48.408117Z INFO sidecar: opencode_lib::cli: ERROR 2026-03-23T17:33:48 +1ms service=mcp clientName=fetch error=MCP error -32601: Method not found failed to get prompts
2026-03-23T17:33:48.408630Z INFO sidecar: opencode_lib::cli: ERROR 2026-03-23T17:33:48 +0ms service=mcp clientName=sequential-thinking error=MCP error -32601: Method not found failed to get prompts
2026-03-23T17:33:48.409052Z INFO sidecar: opencode_lib::cli: ERROR 2026-03-23T17:33:48 +1ms service=mcp clientName=docs-search error=MCP error -32601: Method not found failed to get prompts
2026-03-23T17:33:51.984543Z INFO sidecar: opencode_lib::cli: ERROR 2026-03-23T17:33:51 +3575ms service=mcp clientName=web-search error=MCP error -32601: Method not found failed to get prompts
2026-03-23T17:33:51.985062Z INFO sidecar: opencode_lib::cli: ERROR 2026-03-23T17:33:51 +0ms service=mcp clientName=fetch error=MCP error -32601: Method not found failed to get prompts
2026-03-23T17:33:51.985390Z INFO sidecar: opencode_lib::cli: ERROR 2026-03-23T17:33:51 +1ms service=mcp clientName=sequential-thinking error=MCP error -32601: Method not found failed to get prompts
2026-03-23T17:33:51.985699Z INFO sidecar: opencode_lib::cli: ERROR 2026-03-23T17:33:51 +0ms service=mcp clientName=docs-search error=MCP error -32601: Method not found failed to get prompts
GStreamer element appsink not found. Please install it.
GStreamer element autoaudiosink not found. Please install it

(WebKitWebProcess:236790): GLib-GObject-CRITICAL **: 18:38:36.272: invalid (NULL) pointer instance

(WebKitWebProcess:236790): GLib-GObject-CRITICAL **: 18:38:36.272: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`

### Notify maintainers

@xiaoxiangmoe 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/503170

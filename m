From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cross-seed: core-dump
Date: Mon, 17 Aug 2026 17:51:13 +0000
Message-ID: <553680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553680
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Cross-seed service crashes after config validation

### Steps to reproduce

Not sure what config causes it but here is mine

```
cross-seed = {
    enable = true;
    user = "cross_seed";
    group = "multimedia";
    settingsFile = "${config.sops.directory}/cross-seed";
    settings = {
        port = 2468;
        delay = 30;
        linkDirs = ["/data/downloads/completed/linkDir"];
        matchMode = "safe";
        dataCategory = "cross-seed";
        linkType = "hardlink";
        skipRecheck = false;
        maxDataDepth = 1;
        torznab = let
            indexers = [2 3 5 7 9 12 13 15 17 18];
        in
            map (i: "redacted url") indexers;
        useClientTorrents = true;
        action = "inject";
        notificationWebhookUrls = ["http://localhost:${toString config.services.apprise2gotify.port}/cross-seed"];
      };
};
```

### Expected behaviour

Program does not crash

### Screenshots

_No response_

### Relevant log output

```console
Aug 17 19:34:26 server cross-seed[76529]: 2026-08-17 19:34:26 info: Validating your configuration...
Aug 17 19:34:26 server cross-seed[76529]: 2026-08-17 19:34:26 warn: Set outputDir to null to prevent any issues from occurring (https://www.cross-seed.org/docs/basics/options#outputdir)
Aug 17 19:34:26 server cross-seed[76529]: 2026-08-17 19:34:26 warn: qbittorrentUrl, rtorrentRpcUrl, transmissionRpcUrl, and delugeRpcUrl are deprecated, use torrentClients instead.
Aug 17 19:34:26 server cross-seed[76529]: 2026-08-17 19:34:26 warn: If using Automatic Torrent Management in qBittorrent, please read: https://www.cross-seed.org/docs/v6-migration#new-folder-structure-for-links
Aug 17 19:34:26 server cross-seed[76529]: 2026-08-17 19:34:26 warn: Anthelion (API) was rate limited when fetching caps, snoozing until 2026-08-17 19:46:52
Aug 17 19:34:26 server cross-seed[76529]: 2026-08-17 19:34:26 warn: http://localhost:9696/15/api was rate limited when fetching caps, snoozing until 2026-08-17 19:46:52
Aug 17 19:34:26 server cross-seed[76529]: 2026-08-17 19:34:26 info: [qbittorrent@localhost:8184] Logged in to v5.2.0 successfully
Aug 17 19:34:26 server cross-seed[76529]: 2026-08-17 19:34:26 info: Your configuration is valid!
Aug 17 19:34:26 server cross-seed[76529]: 2026-08-17 19:34:26 info: Indexing client torrents for reverse lookup...
Aug 17 19:34:27 server cross-seed[76529]:   #  /nix/store/glcp73hgagq2b24i80jlgbvj28vdb6kk-nodejs-24.19.0/bin/node[76529]: void node::RemoveEnvironmentCleanupHook(v8::Isolate*, CleanupHook, void*) at ../../src/api/hooks.cc:142
Aug 17 19:34:27 server cross-seed[76529]:   #  Assertion failed: (env) != nullptr
Aug 17 19:34:27 server cross-seed[76529]: ----- Native stack trace -----
Aug 17 19:34:27 server cross-seed[76529]:  1: 0x5b2484f75d43 node::Assert(node::AssertionInfo const&) [/nix/store/glcp73hgagq2b24i80jlgbvj28vdb6kk-nodejs-24.19.0/bin/node]
Aug 17 19:34:27 server cross-seed[76529]:  2: 0x5b2484e4a42d node::RemoveEnvironmentCleanupHook(v8::Isolate*, void (*)(void*), void*) [/nix/store/glcp73hgagq2b24i80jlgbvj28vdb6kk-nodejs-24.19.0/bin/node]
Aug 17 19:34:27 server cross-seed[76529]:  3: 0x74cbac421ae6 Statement::~Statement() [/nix/store/7alclfy94dxa23ypy2a21fdzyz23lw2y-cross-seed-6.13.7/lib/node_modules/cross-seed/node_modules/better-sqlite3/build/Release/better_sqlite3.node]
Aug 17 19:34:27 server cross-seed[76529]:  4: 0x74cbac421c11 Statement::~Statement() [/nix/store/7alclfy94dxa23ypy2a21fdzyz23lw2y-cross-seed-6.13.7/lib/node_modules/cross-seed/node_modules/better-sqlite3/build/Release/better_sqlite3.node]
Aug 17 19:34:27 server cross-seed[76529]:  5: 0x5b2485516bb3  [/nix/store/glcp73hgagq2b24i80jlgbvj28vdb6kk-nodejs-24.19.0/bin/node]
Aug 17 19:34:27 server cross-seed[76529]:  6: 0x5b24855da2c4  [/nix/store/glcp73hgagq2b24i80jlgbvj28vdb6kk-nodejs-24.19.0/bin/node]
Aug 17 19:34:27 server cross-seed[76529]:  7: 0x5b24855db511  [/nix/store/glcp73hgagq2b24i80jlgbvj28vdb6kk-nodejs-24.19.0/bin/node]
Aug 17 19:34:27 server cross-seed[76529]:  8: 0x5b24855df840  [/nix/store/glcp73hgagq2b24i80jlgbvj28vdb6kk-nodejs-24.19.0/bin/node]
Aug 17 19:34:27 server cross-seed[76529]:  9: 0x5b24861ee7f3  [/nix/store/glcp73hgagq2b24i80jlgbvj28vdb6kk-nodejs-24.19.0/bin/node]
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.6-cachyos-lto, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/x6sw6hx2yrnvj1hiixaj5gcvxbsjpbcx-nixos/nixos`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/553680

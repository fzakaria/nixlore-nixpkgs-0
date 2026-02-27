From: "CrystalSplitter" <CrystalSplitter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ergochat: ergochat module defaults to opening the 6667 port
Date: Fri, 27 Feb 2026 08:02:01 +0000
Message-ID: <494626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494626
X-GitHub-Login: CrystalSplitter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

On line 48, ergochat by default opens the 6667 port if the ergo config file is not passed: https://github.com/NixOS/nixpkgs/blob/337e35331766eb979303e7639914c8a80cc02649/nixos/modules/services/networking/ergochat.nix#L48

This is because the of the [lib.mapAttrsRecursive invocation](https://github.com/NixOS/nixpkgs/blob/337e35331766eb979303e7639914c8a80cc02649/nixos/modules/services/networking/ergochat.nix#L141) that ensures the default is merged. However, Nix does not provide a way to remove attributes from the config (at least, I can't find a way to do this). We _can_ override listeners with `mkForce`, but I think we probably shouldn't have insecure defaults.

Keeping open the 6667 port seems insecure as it's the plaintext port, and Ergo itself strongly dis-recommends it. It seems like a bad default. ~~I also thing we should probably allow the defaults to NOT be merged, based on a config option.~~ `mkForce` seems to handle this fine?

### Steps to reproduce

- Enable the module
- Look at the produced output in `/etc/ergo.yaml`
- Attempt to override the port using:

```nix
  services.ergochat = {
    enable = true;
    settings = {
      server = {
        inherit motd;
        motd-formatting = true;
        name = "server.name";
        listeners = {
          # Local loopback only
          "127.0.0.1:6667" = { };
          # External
          ":6697" = {
            tls = {
              cert = "${acmeDir}/fullchain.pem";
              key = "${acmeDir}/key.pem";
            };
            proxy = false;
            min-tls-version = "1.2";
          };
        };
      };
    };
  };
```
See ergochat fail to start up.

```
Feb 27 07:45:27 monotone systemd[1]: Started Ergo IRC daemon.
Feb 27 07:45:27 monotone ergo[62254]: 2026-02-27T07:45:27.969Z : info  : server     : ergo-2.17.0 starting
Feb 27 07:45:27 monotone ergo[62254]: 2026-02-27T07:45:27.970Z : info  : server     : Using config file : /etc/ergo.yaml
Feb 27 07:45:27 monotone ergo[62254]: 2026-02-27T07:45:27.970Z : debug : server     : Regenerating HELP indexes for new languages
Feb 27 07:45:27 monotone ergo[62254]: 2026-02-27T07:45:27.970Z : info  : server     : Using datastore : /var/lib/ergo/ircd.db
Feb 27 07:45:27 monotone ergo[62254]: 2026-02-27T07:45:27.971Z : debug : server     : Loading D/Klines
Feb 27 07:45:27 monotone ergo[62254]: 2026-02-27T07:45:27.976Z : info  : listeners  : now listening on 127.0.0.1:6667, tls=false, proxy=false, tor=false, websocket=false.
Feb 27 07:45:27 monotone ergo[62254]: 2026-02-27T07:45:27.976Z : error : server     : couldn't listen on : :6667 : listen tcp :6667: bind: address already in use
Feb 27 07:45:27 monotone ergo[62254]: 2026-02-27T07:45:27.976Z : info  : listeners  : now listening on :6697, tls=true, proxy=false, tor=false, websocket=false.
Feb 27 07:45:27 monotone ergo[62254]: 2026-02-27T07:45:27.976Z : warn  : listeners  : Warning: your server is configured with public plaintext listener :6667. Consider disabling it for improved security and privacy.
Feb 27 07:45:27 monotone ergo[62254]: 2026-02-27T07:45:27.976Z : error : server     : Could not load server: listen tcp :6667: bind: address already in use
Feb 27 07:45:27 monotone systemd[1]: ergochat.service: Main process exited, code=exited, status=1/FAILURE
Feb 27 07:45:27 monotone systemd[1]: ergochat.service: Failed with result 'exit-code'.
```

### Expected behaviour

Don't default to opening the 6667 port.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

See [ergochat default](https://github.com/ergochat/ergo/blob/3e83f52f3ae2d70012a36729a6014fb10fc2c268/default.yaml#L40)

Workaround with some testing:

```nix
        listeners = lib.mkForce {
          # Local loopback only
          "127.0.0.1:6667" = { };
          # External
          ":6697" = {
            tls = {
              cert = "${acmeDir}/fullchain.pem";
              key = "${acmeDir}/key.pem";
            };
            proxy = false;
            min-tls-version = "1.2";
          };
        };
```

Will fully override the `listeners` entry.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.12, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0`
System type: `x86_64-linux`
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: `/etc/nix/nix.conf`
User configuration files: `/home/lixy/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lixy/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lixy/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lixy/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf`
Store directory: `/nix/store`
State directory: `/nix/var/nix`
Data directory: `/nix/store/qjr1fm8hzppvjmmhk4slxxpa9iv3djfd-lix-2.94.0/share`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers

@lassulus 
@tv

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494626

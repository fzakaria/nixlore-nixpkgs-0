From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reaction: 2.3.0 -> 2.3.1; reaction-plugin-nftables: init
Date: Tue, 05 May 2026 01:01:36 +0000
Message-ID: <516622.c4375741344@nixpkgs.nixlore.dev>
In-Reply-To: <516622@nixpkgs.nixlore.dev>
References: <516622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516622#issuecomment-4375741344
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running reaction with this config

```nix
  services.reaction = {
    enable = true;
    runAsRoot = true;
    loglevel = "WARN";
    settings = {
      plugins = lib.mkForce {
        nftables = {
          enable = true;
          systemd = false;
        };
      };
```

and with these actions

```
    ban4 = {
      ipv4only = true;
      type = "nftables";
      options = {
        action = "add";
        set = "ipv4blocks";
        version = "ipv4";
      };
    };
    ban6 = {
      ipv6only = true;
      type = "nftables";
      options = {
        action = "add";
        set = "ipv6blocks";
        version = "ipv6";
      };
    };
    unban4 = {
      after = duration;
      type = "nftables";
      options = {
        action = "delete";
        set = "ipv4blocks";
      };
    };
    unban6 = {
      after = duration;
      type = "nftables";
      options = {
        action = "delete";
        set = "ipv6blocks";
      };
    };
```

spams me with

```
reaction[442522]: ERROR nginx-bots.bots.ban4: communication with plugin failed: send error: send error: remote endpoint closed channel
```

and if I enable `systemd` I get

```
reaction[443135]: ERROR plugin nftables: could not init communication with plugin: chmux error: end of receive stream. `plugins.nftables.systemd` is set to true, so this may be an issue with systemd's run0. please make sure `sudo run0 ls /` returns the same thing as `sudo ls /` as a test. if run0 can't be found or doesn't output anything, set `plugins.nftables.systemd` to false.]
```

```
# sudo run0 ls /

# sudo ls /
bin  boot  dev	etc  home  lib	lib64  lost+found  nix	proc  root  run  srv  sys  tmp	usr  var
```

Then I enabled polkit to fix run0 and now I'm getting spammed again. But in between I see

```
ERROR plugin nftables: action ko Add 103.166.226.0/24: error (rc = -1: internal:0:0-0: Error: Could not resolve hostname: Name or service not known
ERROR plugin nftables:
ERROR plugin nftables: )
ERROR plugin nftables: action ko Add 1.158.58.0/24: error (rc = -1: internal:0:0-0: Error: Could not resolve hostname: Name or service not known
ERROR plugin nftables:
ERROR plugin nftables: )
ERROR nginx-bots.bots.ban4: communication with plugin failed: send error: send error: remote endpoint closed channel
ERROR plugin nftables: action ko Add 2001:18c0:226::/48: error (rc = -1: internal:0:0-0: Error: Could not resolve hostname: Name or service not known
ERROR plugin nftables:
ERROR plugin nftables: )
ERROR nginx-bots.bots.ban4: communication with plugin failed: send error: send error: remote endpoint closed channel
```

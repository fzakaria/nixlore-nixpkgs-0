From: "joshperry" <joshperry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.BerkeleyDB: db4 pin (26.05) breaks existing db-5.3 data on Linux, e.g. postgrey fails to start
Date: Fri, 23 Oct 2026 16:40:24 +0000
Message-ID: <577940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577940
X-GitHub-Login: joshperry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

ec077bf10c0e ("perlPackages.BerkeleyDB: fix build by pinning to db4", #517349, part of ZHF #516381) switched `perlPackages.BerkeleyDB` from `pkgs.db` (5.3) to `pkgs.db4` (4.8) on **all** platforms. This shipped in 26.05.

The Hydra failure it fixed was aarch64-darwin only (https://hydra.nixos.org/build/327065767):

```
# : BDB2029 TAS: mutex initialize: No such file or directory
t/btree.t ...... Dubious, test returned 255
```

On x86_64-linux, BerkeleyDB 0.65 built against `pkgs.db` (db 5.3.28, perl 5.42.3, current release-26.05) passes the full test suite (`Files=35, Tests=1871 ... Result: PASS`).

Because db4 can't open environments written by db 5.3, the pin is effectively an on-disk format downgrade for existing Linux users, with no release note. After upgrading 25.11 → 26.05, `services.postgrey` crash-loops:

```
postgrey[359262]: ERROR: can't create DB environment: No such file or directory (dbdir: /var/postgrey uid/gid: 258,258)
systemd[1]: postgrey.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
```

With postgrey down, postfix's `check_policy_service unix:postgrey/socket` defers all inbound mail. Anything else that uses `perlPackages.BerkeleyDB` with persistent data is presumably affected the same way.

### Workaround

```nix
nixpkgs.overlays = [ (final: prev: {
  postgrey = prev.postgrey.override {
    perlPackages = prev.perlPackages // {
      BerkeleyDB = prev.perlPackages.BerkeleyDB.overrideAttrs {
        preConfigure = ''
          echo "LIB = ${final.db.out}/lib" > config.in
          echo "INCLUDE = ${final.db.dev}/include" >> config.in
        '';
      };
    };
  };
}) ];
```


### Steps to reproduce

1. Run `services.postgrey` on 25.11 so `/var/postgrey` gets populated (db 5.3).
2. Upgrade to 26.05.
3. `postgrey.service` fails as above. With an empty `/var/postgrey` it starts fine.

### Minimal reproducer

```nix

```

### Expected behaviour

Existing database files written in 25.11 should load on 26.05.

### Screenshots

_No response_

### Relevant log output

```console
Oct 23 10:07:02 liver systemd[1]: Starting Postfix Greylisting Service...                                                                                                                
  Oct 23 10:07:02 liver systemd[1]: Started Postfix Greylisting Service.                                                                                                                   
  Oct 23 10:07:02 liver postgrey[359262]: Attempt to call undefined import method with arguments ("1.05") via package "IO::Multiplex" (Perhaps you forgot to load the package?) at         
  /nix/store/aglv1w2xs11hxysxqbkq293di22q8cya-perl5.42.3-Net-Server-2.014/lib/perl5/site_perl/5.42.3/Net/Server/Multiplex.pm line 26.                                                      
  Oct 23 10:07:02 liver postgrey[359262]: Possible precedence problem between ! and string eq at                                                                                           
  /nix/store/6vncjqmhdy5xx7qj9vabw0p9241dyjz5-perl5.42.3-BerkeleyDB-0.65/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi/BerkeleyDB.pm line 829.                                      
  Oct 23 10:07:02 liver postgrey[359262]: Possible precedence problem between ! and string eq at                                                                                           
  /nix/store/6vncjqmhdy5xx7qj9vabw0p9241dyjz5-perl5.42.3-BerkeleyDB-0.65/lib/perl5/site_perl/5.42.3/x86_64-linux-thread-multi/BerkeleyDB.pm line 997.                                      
  Oct 23 10:07:02 liver postgrey[359262]: 2026/10/23-10:07:02 postgrey (type Net::Server::Multiplex) starting! pid(359262)                                                                 
  Oct 23 10:07:02 liver postgrey[359262]: Binding to UNIX socket file "/var/lib/postfix/queue/postgrey/socket"                                                                             
  Oct 23 10:07:02 liver postgrey[359262]: Setting gid to "258 258"                                                                                                                         
  Oct 23 10:07:02 liver postgrey[359262]: Setting uid to "258"                                                                                                                             
  Oct 23 10:07:02 liver postgrey[359262]: ERROR: can't create DB environment: No such file or directory (dbdir: /var/postgrey uid/gid: 258,258)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.05 (Yarara), 26.05.20261020.cd4ea8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/x605rbj3d9bjxd3zdnqy0iphq7g6ly50-source`

### Notify maintainers

@iamanaws  (author of #517349)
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
GitHub: https://github.com/NixOS/nixpkgs/issues/577940

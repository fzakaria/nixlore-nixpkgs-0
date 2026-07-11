From: "Kropatz" <Kropatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/syncthing: merge-syncthing-config breaks with unix socket
Date: Sat, 11 Jul 2026 11:32:09 +0000
Message-ID: <540717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540717
X-GitHub-Login: Kropatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

merge-syncthing-config fails with "curl: (3) URL rejected: Bad hostname" when syncthing is configured to use a unix socket.

Maybe this is a behavioural change with a newer curl version where it doesn't accept "." anymore as the hostname? Putting "anything" instead works.
Fail:
```
curl --unix-socket /data/synced/gui-socket http://./rest/noauth/health
curl: (3) URL rejected: Bad hostname
```
Ok:
```
curl --unix-socket /data/synced/gui-socket http://anything/rest/noauth/health 
{
  "status": "OK"
}
```

### Steps to reproduce

1. Set up syncthing with a unix socket (e.g. specify "/syncthing-socket" in services.syncthing.guiAddress)
2. Add something to settings = { ... }
3. Start syncthing-init service (by rebuilding or manually)
### Expected behaviour

The syncthing-init doesn't fail

### Screenshots

_No response_

### Relevant log output

```console
Jul 11 13:17:27 server-vm l92m4dbmh4xk5632xx0fqsihdir0fdaz-merge-syncthing-config[42661]: curl: (3) URL rejected: Bad hostname
Jul 11 13:17:28 server-vm l92m4dbmh4xk5632xx0fqsihdir0fdaz-merge-syncthing-config[42661]: curl: (3) URL rejected: Bad hostname
Jul 11 13:17:29 server-vm l92m4dbmh4xk5632xx0fqsihdir0fdaz-merge-syncthing-config[42661]: curl: (3) URL rejected: Bad hostname
Jul 11 13:17:30 server-vm l92m4dbmh4xk5632xx0fqsihdir0fdaz-merge-syncthing-config[42661]: curl: (3) URL rejected: Bad hostname
Jul 11 13:17:31 server-vm l92m4dbmh4xk5632xx0fqsihdir0fdaz-merge-syncthing-config[42661]: curl: (3) URL rejected: Bad hostname
Jul 11 13:17:32 server-vm l92m4dbmh4xk5632xx0fqsihdir0fdaz-merge-syncthing-config[42661]: curl: (3) URL rejected: Bad hostname



Command that I found in ps:
/nix/store/p4j27d0562xma7y3hpls2lm6v20sbfcv-curl-8.21.0-bin/bin/curl -sSLk -H @/run/syncthing-init/headers --retry 1000 --retry-delay 1 --retry-all-errors -o /dev/null -w %header{Content-Type} --unix-socket /data/synced/gui-socket http://./rest/noauth/health
curl: (3) URL rejected: Bad hostname
curl: (3) URL rejected: Bad hostname
curl: (3) URL rejected: Bad hostname
curl: (3) URL rejected: Bad hostname
curl: (3) URL rejected: Bad hostname
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260708.0bb7ec5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/gdsajkamj68va7gl12sdqj4q562jg6rm-source`

### Notify maintainers

@doronbehar 
@Seudonym 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/540717

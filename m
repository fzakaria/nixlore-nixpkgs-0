From: "micartey" <micartey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sunshine: Does not work after upgrade 25.05 -> 25.11
Date: Tue, 30 Dec 2025 00:12:14 +0000
Message-ID: <475181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475181
X-GitHub-Login: micartey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I upgraded from 25.05 to 25.11.

Now I cannot use sunshine anymore. Here is my config:

```nix
{
  services.sunshine = {
    enable = true;
    autoStart = false;
    capSysAdmin = true;
    openFirewall = true;
  };
}
```

When I run it as a user systemd service it crashes with a huge dump core. Right after connecting to it.
The last logs are:

```
Dez 29 15:14:07 home sunshine[461082]: [2025-12-29 15:14:07.858]: Info: Using normal encoding mode
Dez 29 15:14:07 home sunshine[461082]: [2025-12-29 15:14:07.858]: Info: Using default rate control
Dez 29 15:14:07 home sunshine[461082]: [2025-12-29 15:14:07.866]: Info: Minimum FPS target set to ~15fps (66.6667ms)
Dez 29 15:14:07 home sunshine[461082]: [2025-12-29 15:14:07.872]: Error: Couldn't import RGB Image: 00003009
```

When I install sunshine to my system and run it as admin, it doesn't crash, but I have no sound.
Something seems wrong with the `capSysAdmin` option. The sound issue (probably) happens because sunshine needs to run as the same user as my sound service.

I downgraded sunshine to use an older version from 25.05 and everything works fine with the older version...
So now I am stuck to use the sunshine package from the 25.05 branch. 

### Steps to reproduce

I doubt it is easily reproduced...

1. Have a system on 25.05 which has sunshine installed
2. Update to 25.11 and try to use sunshine

### Expected behaviour

Sunshine shouldn't crash

### Screenshots

_No response_

### Relevant log output

```console
Dez 29 15:14:07 home sunshine[461082]: [2025-12-29 15:14:07.858]: Info: Using normal encoding mode
Dez 29 15:14:07 home sunshine[461082]: [2025-12-29 15:14:07.858]: Info: Using default rate control
Dez 29 15:14:07 home sunshine[461082]: [2025-12-29 15:14:07.866]: Info: Minimum FPS target set to ~15fps (66.6667ms)
Dez 29 15:14:07 home sunshine[461082]: [2025-12-29 15:14:07.872]: Error: Couldn't import RGB Image: 00003009
```

Followed by a huge stack dump

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.20251204.c97c47f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/hv1dx0bah4m1mw2asfrg29wl17by9ngd-source`

### Notify maintainers

@devusb

---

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475181

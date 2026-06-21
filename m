From: "Himura2la" <Himura2la@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/howdy: incompatible with polkit-127
Date: Sun, 21 Jun 2026 15:53:27 +0000
Message-ID: <483867.c4762501352@nixpkgs.nixlore.dev>
In-Reply-To: <483867@nixpkgs.nixlore.dev>
References: <483867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483867#issuecomment-4762501352
X-GitHub-Login: Himura2la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was right about to create a duplicate issue!

howdy: authentication via GNOME's Authentication Required window is broken

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

If some GUI program tries to get su, nothing happens, and journal flood starts. After lock/unlock, the screen turns out blocked with a non-interactive broken "Authentication Required" window in the top left corner.

### Steps to reproduce

1. install howdy with ir-emitter:
    ```nix
    services = {
      howdy.enable = true;
      howdy.control = "sufficient";
      linux-enable-ir-emitter.enable = true;
    };
    ```
2. open GParted

### Expected behaviour

GParted gets sudo access and opens its window

### Screenshots

_No response_

### Relevant log output
```console
июн 21 19:15:00 fj systemd[1]: Starting Authorization Manager Agent Helper (PID 125551/UID 1000)...
июн 21 19:15:00 fj pam_howdy[128489]: Failure, not possible to open camera at configured path
июн 21 19:15:00 fj pam_howdy[128489]: pam_unix(polkit-1:auth): conversation failed
июн 21 19:15:00 fj polkit-agent-helper-1[128489]: polkit-agent-helper-1: pam_authenticate failed: Authentication failure
июн 21 19:15:00 fj pam_howdy[128489]: pam_unix(polkit-1:auth): auth could not identify password for [himura]
июн 21 19:15:00 fj systemd[1]: polkit-agent-helper@7258-4947-125551_125552-1000.service: Deactivated successfully.
июн 21 19:15:00 fj systemd[1]: Finished Authorization Manager Agent Helper (PID 125551/UID 1000).
июн 21 19:15:00 fj gnome-shell[125551]: Unknown line 'Howdy could not find a camera device at the path specified in the config file.' from helper
июн 21 19:15:00 fj systemd[1]: Starting Authorization Manager Agent Helper (PID 125551/UID 1000)...
июн 21 19:15:00 fj pam_howdy[128498]: Failure, not possible to open camera at configured path
июн 21 19:15:00 fj pam_howdy[128498]: pam_unix(polkit-1:auth): conversation failed
июн 21 19:15:00 fj polkit-agent-helper-1[128498]: polkit-agent-helper-1: pam_authenticate failed: Authentication failure
июн 21 19:15:00 fj pam_howdy[128498]: pam_unix(polkit-1:auth): auth could not identify password for [himura]
июн 21 19:15:01 fj systemd[1]: polkit-agent-helper@7259-4948-125551_125552-1000.service: Deactivated successfully.
июн 21 19:15:01 fj systemd[1]: Finished Authorization Manager Agent Helper (PID 125551/UID 1000).
июн 21 19:15:01 fj gnome-shell[125551]: Unknown line 'Howdy could not find a camera device at the path specified in the config file.' from helper
июн 21 19:15:01 fj systemd[1]: Starting Authorization Manager Agent Helper (PID 125551/UID 1000)...
июн 21 19:15:01 fj pam_howdy[128507]: Failure, not possible to open camera at configured path
июн 21 19:15:01 fj pam_howdy[128507]: pam_unix(polkit-1:auth): conversation failed
июн 21 19:15:01 fj polkit-agent-helper-1[128507]: polkit-agent-helper-1: pam_authenticate failed: Authentication failure
```
### Additional context

My GPT 5.5 agent fixed it like this:
```nix
  systemd.services."polkit-agent-helper@".serviceConfig = {
    PrivateDevices = false;
    DeviceAllow = [ "char-video4linux rw" ];
  };
```
the fix seems working, and maybe deserves to be in the upstream.

### System metadata

[himura@fj:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.05 (Yarara), 26.05.20260611.a037402`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/9figz32vbiblaw5x3li1hc8q9qwlwf27-source`

### Notify maintainers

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

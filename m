From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services/networking/wpa_supplicant.nix: failed chown due to Read-only file system
Date: Sun, 31 May 2026 20:09:18 +0000
Message-ID: <526488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526488
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

wpa_supplicant service fails in attempt to change ownership recursively in `/etc/wpa_supplicant` .

Relevant code

https://github.com/NixOS/nixpkgs/blob/b7d6bfe6d1a56d46c9ac7ec8e2f07a65186f8034/nixos/modules/services/networking/wpa_supplicant.nix#L122-L127

https://github.com/NixOS/nixpkgs/blob/b7d6bfe6d1a56d46c9ac7ec8e2f07a65186f8034/nixos/modules/services/networking/wpa_supplicant.nix#L82-L86

### Steps to reproduce

Configure `networking.wireless` with non-declarative config.
Before upgrading to 26.05 per [release notes](https://nixos.org/manual/nixos/stable/release-notes#sec-release-26.05) I moved my existing `/etc/wpa_supplicant.conf` into `/etc/wpa_supplicant` (created along the way) and added

```nix
networking.wireless.extraConfigFiles = [ "/etc/wpa_supplicant/home.conf" ]; # TODO: ensure wpa_supplicant can read it
```

Try switch

### Expected behaviour

I was expecting it to fail as I still had to do `chown` with new user `wpa_supplicant` that only added after in 26.05.  
I was planning to do chown and restart service.
But it failed even before starting.

### Screenshots

```
× wpa_supplicant-wlan0.service - WPA Supplicant instance for interface wlan0
     Loaded: loaded (/etc/systemd/system/wpa_supplicant-wlan0.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Sun 2026-05-31 21:34:41 CEST; 289ms ago
   Duration: 1month 1w 5d 23h 19min 15.273s
 Invocation: f32b8762db9242f48b34687d149e630f
    Process: 1522756 ExecStartPre=/nix/store/9ypz3flqsrl5xl495mm8h645gadjsxi1-coreutils-9.11/bin/touch /etc/wpa_supplicant/imperative.conf (code=exited, status=0/SUCCESS)
    Process: 1522767 ExecStartPre=/nix/store/9ypz3flqsrl5xl495mm8h645gadjsxi1-coreutils-9.11/bin/chmod 664 /etc/wpa_supplicant/imperative.conf (code=exited, status=0/SUCCESS)
    Process: 1522778 ExecStartPre=/nix/store/9ypz3flqsrl5xl495mm8h645gadjsxi1-coreutils-9.11/bin/chown -R wpa_supplicant:wpa_supplicant /etc/wpa_supplicant (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 3.1M
        CPU: 14ms

May 31 21:34:41 ony systemd[1]: Starting WPA Supplicant instance for interface wlan0...
May 31 21:34:41 ony chown[1522778]: chown: changing ownership of '/etc/wpa_supplicant/home.conf': Read-only file system
May 31 21:34:41 ony systemd[1]: wpa_supplicant-wlan0.service: Control process exited, code=exited, status=1/FAILURE
May 31 21:34:41 ony systemd[1]: wpa_supplicant-wlan0.service: Failed with result 'exit-code'.
May 31 21:34:41 ony systemd[1]: Failed to start WPA Supplicant instance for interface wlan0.
```

### Relevant log output

```console
ls -la /etc/wpa_supplicant


drwxr-xr-x wpa_supplicant wpa_supplicant  68 B  Sun May 31 21:34:40 2026  .
drwxr-xr-x root           root           1.6 KB Sun May 31 21:34:40 2026  ..
.rw-r----- wpa_supplicant wpa_supplicant 168 B  Sun Jan 17 13:37:02 2021  home.conf
.rw-rw-r-- wpa_supplicant wpa_supplicant   0 B  Sun May 31 21:34:41 2026  imperative.conf
lrwxrwxrwx wpa_supplicant wpa_supplicant  37 B  Sun May 31 21:34:40 2026  nixos.conf ⇒ /etc/static/wpa_supplicant/nixos.conf



cat /etc/wpa_supplicant/nixos.conf


pmf=1
```

### Additional context

Since I was planning to do `chown` myself work-around:

```nix
  networking.wireless.extraConfig = ''
    # dummy to skip broken chown -R wpa_supplicant:wpa_supplicant /etc/wpa_supplicant
  '';
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9, NixOS, 26.05 (Yarara), 26.05.20260529.e8e446a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(mykola): `"nixpkgs-unstable-21.11pre310022.14b0f20fa1f"`
 - channels(root): `"nixos-21.11.334684.1158f346391"`
 - nixpkgs: `/nix/store/mkjiaa6rqz1rxl9w8h1q56w1kc59ifb7-source`

### Notify maintainers

@rnhmjoj 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/526488

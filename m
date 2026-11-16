From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pangolin: permission denied while trying to read acme.json
Date: Mon, 16 Nov 2026 11:49:26 +0000
Message-ID: <588978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588978
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Pangolin includes a feature that monitors the status and validity of SSL/TLS certificates managed by Traefik. By default, Pangolin reads certificate information directly from Traefik's ACME storage file.

However, when Pangolin attempts to access this file, it encounters a filesystem permission error.
For security reasons, this file must be created with restrictive permissions (commonly 0600), allowing access only to the user running Traefik.

Therefore Pangolin cannot read or even inspect the file because it lacks the necessary filesystem permissions, and some functionality is missing.

### Steps to reproduce

1. Enable Pangolin module and configure it
2. Create the first resource with SSL enabled
3. Open Pangolin logs using `journalctl`
4. Observe the permission issue in logs and wrong status in the web UI

### Expected behaviour

If it's possible, Pangolin should be able to read that file.

### Screenshots

_No response_

### Relevant log output

```console
lis 16 11:23:33 atlas pangolin[943]: 2026-11-16T11:23:33+00:00 [warn]: acmeCertSync: cannot stat path "config/letsencrypt/acme.json": Error: EACCES: permission denied, stat 'config/letsencrypt/acme.json'
```

### Additional context

```nix
systemd.tmpfiles.rules = [
  "a+ /var/lib/pangolin/config/letsencrypt - - - - u:pangolin:--x"
  "a+ /var/lib/pangolin/config/letsencrypt/acme.json - - - - u:pangolin:r--"
];
```

If I'm correct, this should add new ACLs without changing existing permission bits.
But I'm not sure what will happen if Traefik regenerates that file, overrides might get lost.
I'll try to test this workaround soon.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.63, NixOS, 26.11 (Zokor), 26.11.20261111.d4f25a3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/yxkqzvl5bf7knrh55lbl5xjxksq6ydmp-source`

### Notify maintainers

@jackrosenberg @water-sucks 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/588978

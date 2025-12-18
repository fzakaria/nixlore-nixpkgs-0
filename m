From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/rtorrent: Bad return code
Date: Thu, 18 Dec 2025 14:08:43 +0000
Message-ID: <472034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472034
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

It may be connected to #470991. This PR fixed #445186, but I still unable to start rtorrent systemd service due to bad return code in rtorrent.rc.

### Steps to reproduce

My module looks like this:

    {
      services.rtorrent = {
        enable = true;
      };
      environment.persistence."/persist".directories = [
        "/var/lib/rtorrent"
      ];
      users.users.rtorrent.extraGroups = [
        "users"
        "storage"
      ];
    }

### Expected behaviour

rTorrent systemd service starts succesfully.


### Relevant log output

```console
Dec 18 16:11:53 nixos systemd[1]: Started rTorrent system service.
Dec 18 16:11:53 nixos rtorrent[32234]: rtorrent: caughtN7torrent11input_errorE : Failed to parse command line option: Error in option file: /nix/store/f7rlz8bs3m0ndflm0hf55jd1w6qwimq1-rtorrent.rc:9: Bad return code.
Dec 18 16:11:53 nixos systemd[1]: rtorrent.service: Main process exited, code=exited, status=255/EXCEPTION
Dec 18 16:11:53 nixos systemd[1]: rtorrent.service: Failed with result 'exit-code'.
Dec 18 16:11:54 nixos systemd[1]: rtorrent.service: Scheduled restart job, restart counter is at 5.
Dec 18 16:11:54 nixos systemd[1]: rtorrent.service: Start request repeated too quickly.
Dec 18 16:11:54 nixos systemd[1]: rtorrent.service: Failed with result 'exit-code'.
Dec 18 16:11:54 nixos systemd[1]: Failed to start rTorrent system service.
```

### Additional context

This error refers to line 9 in rtorrent.rc:
`execute.throw = sh, -c, (cat, "mkdir -p ", (cfg.basedir), "/session ", (cfg.watch), " ", (cfg.logs))`


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 26.05 (Yarara), 26.05.20251215.09b8fda`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.14.0) 2.32.4`
 - nixpkgs: `/nix/store/sxx303my1hxx6zrbcrpwgjgvp9n1gd8v-source`

### Notify maintainers

@ebzzry
@codyopel
@thiagokokada

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/472034

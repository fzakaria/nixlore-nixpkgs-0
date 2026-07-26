From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Navidrome: Unable to access library directories outside CWD
Date: Sun, 26 Jul 2026 21:41:11 +0000
Message-ID: <546083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546083
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I have my music folder set to `/media/lib/music`.

When a scan is attempted, it fails with:
```log
Jul 26 16:53:34 jammy navidrome[36674]: time="2026-07-26T16:53:34-04:00" level=info msg="Loaded configuration" file=/nix/store/m2wam07vpx8hxrjkfwj5qb65w4264046-navidrome.json
Jul 26 16:53:34 jammy navidrome[36674]: time="2026-07-26T16:53:34-04:00" level=info msg="Scanner: Starting scan" fullScan=false numLibraries=1
Jul 26 16:53:34 jammy navidrome[36674]: time="2026-07-26T16:53:34-04:00" level=warning msg="Scanner: Target folder does not exist." error="open .: permission denied" path=.
Jul 26 16:53:34 jammy navidrome[36674]: time="2026-07-26T16:53:34-04:00" level=info msg="Scanner: Finished scanning all libraries" duration=13.6ms
```
The permissions are fine in reality, because the work once I do the next step. Also note the `open .` and `path=.`

If I set
`systemd.services.navidrome.serviceConfig.WorkingDirectory = lib.mkForce "/";`

it works fine. 

### Steps to reproduce

```nix
  # Library is managed by Lidarr, and it owns all the files
  users.users.navidrome.extraGroups = lib.mkIf config.services.lidarr.enable [
    config.services.lidarr.group
  ];

  services.navidrome = {
    enable = true;

    settings = {
      Agents = "listenbrainz";
      AlbumPlayCountMode = "normalized";
      DefaultShareExpiration = "24h";
      SessionTimeout = "10h";
      ShareURL = "...";
      UIWelcomeMessage = ":3c";
      MusicFolder = "/media/lib/music";
     DataFolder = "/var/lib/navidrome";
     CacheFolder = "/var/lib/navidrome";

      # NOTE: This is within the `pivot_root` of the server, as Navidrome is the one that creates
      # the socket. So in reality this is "${systemd.services.navidrome.RootDirectory}/server.socket"
      # Which should be "/run/navidrome/server.socket"
      Address = "unix:/server.socket";
      UnixSocketPerm = "0660";

      # We will manage our own backups with downtime.
      Backup.Count = 0;
    };
  };
```
Start service

### Expected behaviour

It is able to scan outside CWD

### Screenshots

_No response_

### Relevant log output

```console
Jul 26 16:53:32 jammy navidrome[36649]: time="2026-07-26T16:53:32-04:00" level=info msg="----> Navidrome server is ready!" address="unix:/server.socket" startupTime=57.6ms tlsEnabled=false
Jul 26 16:53:34 jammy navidrome[36649]: time="2026-07-26T16:53:34-04:00" level=info msg="Executing initial scan"
Jul 26 16:53:34 jammy navidrome[36674]: time="2026-07-26T16:53:34-04:00" level=info msg="Loaded configuration" file=/nix/store/m2wam07vpx8hxrjkfwj5qb65w4264046-navidrome.json
Jul 26 16:53:34 jammy navidrome[36674]: time="2026-07-26T16:53:34-04:00" level=info msg="Scanner: Starting scan" fullScan=false numLibraries=1
Jul 26 16:53:34 jammy navidrome[36674]: time="2026-07-26T16:53:34-04:00" level=warning msg="Scanner: Target folder does not exist." error="open .: permission denied" path=.
Jul 26 16:53:34 jammy navidrome[36674]: time="2026-07-26T16:53:34-04:00" level=info msg="Scanner: Finished scanning all libraries" duration=13.6ms
Jul 26 16:53:34 jammy navidrome[36649]: time="2026-07-26T16:53:34-04:00" level=info msg="Scan completed"
Jul 26 16:55:00 jammy navidrome[36649]: time="2026-07-26T16:55:00-04:00" level=info msg="Triggering on-demand scan" fullScan=true requestId=jammy/LqB4MClpv2-000018 user=rsmyth
Jul 26 16:55:00 jammy navidrome[36751]: time="2026-07-26T16:55:00-04:00" level=info msg="Loaded configuration" file=/nix/store/m2wam07vpx8hxrjkfwj5qb65w4264046-navidrome.json
Jul 26 16:55:00 jammy navidrome[36751]: time="2026-07-26T16:55:00-04:00" level=info msg="Scanner: Starting scan" fullScan=true numLibraries=1
Jul 26 16:55:00 jammy navidrome[36751]: time="2026-07-26T16:55:00-04:00" level=warning msg="Scanner: Target folder does not exist." error="open .: permission denied" path=.
Jul 26 16:55:00 jammy navidrome[36751]: time="2026-07-26T16:55:00-04:00" level=info msg="Scanner: Finished scanning all libraries" duration=13.4ms
```

### Additional context

I also had to set `settings.DataFolder` or else it would create the database in the root of the pivot_root instead of at `/var/lib/navidrome` which I found strange. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.39, NixOS, 26.11 (Zokor), 26.11pre1040357.e2587caef70c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/rsmyth/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/rsmyth/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/rsmyth/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/rsmyth/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/mwk1a0q17yvkicf22gg1az0jzkj2p7v3-lix-2.96.0-pre-20260408_bc9fb560ac2d/share`
 - nixpkgs: `/etc/nixos/nixpkgs`

### Notify maintainers

@fsnkty @tebriel 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/546083

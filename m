From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plexmediaserver: cuda crash bug
Date: Sun, 04 Jan 2026 03:19:53 +0000
Message-ID: <476771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476771
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I have two plex machines, one is a old sandybridge computer, and one is my personal homelab with a gtx 1050 for encoding video. I believe cuda is causing the issue due to the traceback.

### Steps to reproduce

enable cuda
`cudaSupport = true;`

rebuild on a computer with plexmediaserver

### Expected behaviour

Process does not crash

### Screenshots

_No response_

### Relevant log output

```console
Jan 03 22:08:48 Paisley-Park systemd[1]: Starting Plex Media Server...
Jan 03 22:08:48 Paisley-Park systemd[1]: Started Plex Media Server.
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596645]: ****** PLEX MEDIA SERVER CRASHED, CRASH REPORT WRITTEN: /var/lib/plex/Plex Media Server/Crash Reports/1.42.2.10156-f737b826c/PLEX MEDIA SERVER/9b119c15-64c4-45fe-a0c3c39d-a0d6c8fd.dmp
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]: Error in command line:the argument for option '--serverUuid' should follow immediately after the equal sign
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]: Crash Uploader options:
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]: Minidump Upload options:
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]:   --directory arg        Directory to scan for crash reports
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]:   --serverUuid arg       UUID of the server that crashed
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]:   --platform arg         Platform string
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]:   --platformVersion arg  Platform version string
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]:   --vendor arg           Vendor string
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]:   --device arg           Device string
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]:   --model arg            Device model string
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]:   --allowRetries arg     Whether we will allow retries
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]: Session Health options:
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]:   --sessionStatus arg    Seassion health status (exited, crashed, or abnormal)
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]:   --sessionStart arg     Session start timestamp in UTC or epoch time
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]:   --sessionDuration arg  Session duration in seconds
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]: Common options:
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]:   --userId arg           User that owns this product
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]:   --version arg          Version of the product
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]:   --sentryUrl arg        Sentry URL to upload to
Jan 03 22:08:48 Paisley-Park plexmediaserver[1596652]:   --sentryKey arg        Sentry Key for the project
Jan 03 22:08:48 Paisley-Park systemd-coredump[1596654]: [🡕] Process 1596645 (Plex Media Serv) of user 193 dumped core.
                                                        
                                                        Module libgcompat.so.0 without build-id.
                                                        Module ld-musl-x86_64.so.1 without build-id.
                                                        Module libc++.so.2 without build-id.
                                                        Stack trace of thread 1596645:
                                                        #0  0x00007f95f38d196c n/a (libcuda.so.1 + 0x2d196c)
                                                        #1  0x00007f95f3931612 n/a (libcuda.so.1 + 0x331612)
                                                        #2  0x00007f95f3927390 cuInit (libcuda.so.1 + 0x327390)
                                                        #3  0x00007f95fe2d160f n/a (Plex Media Server + 0x10d160f)
                                                        #4  0x00007f95fe2d2312 n/a (Plex Media Server + 0x10d2312)
                                                        #5  0x00007f95fe3bc8af n/a (Plex Media Server + 0x11bc8af)
                                                        #6  0x00007f95fe3b94ac n/a (Plex Media Server + 0x11b94ac)
                                                        #7  0x00007f95fe3634ab n/a (Plex Media Server + 0x11634ab)
                                                        #8  0x00007f95fe363471 n/a (Plex Media Server + 0x1163471)
                                                        #9  0x00007f95fe4236a5 n/a (Plex Media Server + 0x12236a5)
                                                        #10 0x00007f95fe3631bd n/a (Plex Media Server + 0x11631bd)
                                                        #11 0x00007f95fe2fac24 n/a (Plex Media Server + 0x10fac24)
                                                        #12 0x00007f95fe432195 n/a (Plex Media Server + 0x1232195)
                                                        #13 0x00007f95fe7eda62 n/a (ld-musl-x86_64.so.1 + 0x52a62)
                                                        ELF object binary architecture: AMD x86-64
Jan 03 22:08:48 Paisley-Park systemd[1]: plex.service: Main process exited, code=exited, status=139/n/a
Jan 03 22:08:48 Paisley-Park systemd[1]: plex.service: Failed with result 'exit-code'.
Jan 03 22:08:48 Paisley-Park systemd[1]: plex.service: Scheduled restart job, restart counter is at 5.
Jan 03 22:08:48 Paisley-Park systemd[1]: plex.service: Start request repeated too quickly.
Jan 03 22:08:48 Paisley-Park systemd[1]: plex.service: Failed with result 'exit-code'.
Jan 03 22:08:48 Paisley-Park systemd[1]: Failed to start Plex Media Server.
```

### Additional context

[plex.dmp.txt](https://github.com/user-attachments/files/24419776/plex.dmp.txt)

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20260102.64049ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"home-manager, nixos"`
 - channels(redhawk): `""`
 - nixpkgs: `/nix/store/llpp2pmwcm81h1j45bw4mz9ifxgfxmzj-source`
```

### Notify maintainers

@badmutex @Forkk @LnL7 @pjones @thoughtpolice @MayNiklas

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476771

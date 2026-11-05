From: "Phantomwise" <Phantomwise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: exactaudiocopy (cygwin dependency outdated and removed from source)
Date: Thu, 05 Nov 2026 20:22:34 +0000
Message-ID: <583774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583774
X-GitHub-Login: Phantomwise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

1. Have the package in your config (stable channel)
2. Update channel and try to rebuild
3. Build fails

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
building '/nix/store/grnz8pv693rq6z71jz6ysk61f69p2lzv-nixos-help.drv'...
building '/nix/store/v3262qy9c45jalhmk9q591slli82aj67-cygwin-3.6.6-1-x86_64.tar.xz.drv'...
structuredAttrs is enabled

trying https://mirrors.kernel.org/sourceware/cygwin/x86_64/release/cygwin/cygwin-3.6.6-1-x86_64.tar.xz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
error: cannot download cygwin-3.6.6-1-x86_64.tar.xz from any mirror
error: Cannot build '/nix/store/v3262qy9c45jalhmk9q591slli82aj67-cygwin-3.6.6-1-x86_64.tar.xz.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/zg16y0s77hcg1iiv80pgzjza2h9lfj54-cygwin-3.6.6-1-x86_64.tar.xz
building '/nix/store/0vjisx4c7cv4zvv00q5882hvdbl4kk75-eac-1.8.exe.drv'...
error: Cannot build '/nix/store/bpiplcn49vm9c2rg94da3y3mwpk8vn7n-patched_eac-1.8.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lpfa7hvf2dngvlz14b0qk4qs0fgsk5f7-patched_eac-1.8.0
building '/nix/store/mj6jp9y6pg6ba81r4f3g1gkcb0209cf5-linux-7.3.1-modules-shrunk.drv'...
error: Cannot build '/nix/store/wz7x96a1v6ldl9szh1zi0w0wrfqw630a-exact-audio-copy.desktop.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0pivp7gzc40sk9sgdw9cw5bc1y5d1jla-exact-audio-copy.desktop
error: Cannot build '/nix/store/24agywhprbn5kbdv7zl4874smg6qj3xp-exact-audio-copy-1.8.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cqm194mfh6lnjz0qykzzsmh9rn5wnhz3-exact-audio-copy-1.8.0
error: Cannot build '/nix/store/9nhwa3i4rhr1bahiaraqvg6cv3ax7dh7-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mwnxg04n2m8vcgw6204sisg31z8ccac9-system-path
error: Cannot build '/nix/store/bzn19l7yjdlz4j28xs5klcvakwjc17zp-nixos-system-nixos-26.05.13446.7dcdd87373d7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9fm6kqdl3sdx0lms3p4h3pw08pyg59ji-nixos-system-nixos-26.05.13446.7dcdd87373d7
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link --include nixos-config=/etc/nixos/configuration-desktop.nix' returned non-zero exit status 1.


~/Sync/dotfiles-nix/nix> curl -4 -sI https://mirrors.kernel.org/sourceware/cygwin/x86_64/release/cygwin/cygwin-3.6.6-1-x86_64.tar.xz | head -n 5
HTTP/2 404 
server: nginx
date: Thu, 05 Nov 2026 19:55:56 GMT
content-type: text/html; charset=utf-8
content-length: 1807

$ curl -s https://mirrors.kernel.org/sourceware/cygwin/x86_64/release/cygwin/ | grep -o 'cygwin-.*' | sort -u
cygwin-3.6.10-1-x86_64.hint">cygwin-3.6.10-1-x86_64.hint</a>                        13-Jul-2026 20:30     172
cygwin-3.6.10-1-x86_64.tar.xz">cygwin-3.6.10-1-x86_64.tar.xz</a>                      13-Jul-2026 20:30      2M
cygwin-3.6.11-1-x86_64.hint">cygwin-3.6.11-1-x86_64.hint</a>                        01-Oct-2026 22:23     172
cygwin-3.6.11-1-x86_64.tar.xz">cygwin-3.6.11-1-x86_64.tar.xz</a>                      01-Oct-2026 22:23      2M
cygwin-3.6.12-1-x86_64.hint">cygwin-3.6.12-1-x86_64.hint</a>                        26-Oct-2026 00:38     172
cygwin-3.6.12-1-x86_64.tar.xz">cygwin-3.6.12-1-x86_64.tar.xz</a>                      26-Oct-2026 00:38      2M
cygwin-3.6.7-1-x86_64.hint">cygwin-3.6.7-1-x86_64.hint</a>                         02-Mar-2026 20:22     172
cygwin-3.6.7-1-x86_64.tar.xz">cygwin-3.6.7-1-x86_64.tar.xz</a>                       02-Mar-2026 20:22      2M
cygwin-3.6.9-1-x86_64.hint">cygwin-3.6.9-1-x86_64.hint</a>                         21-Apr-2026 15:56     172
cygwin-3.6.9-1-x86_64.tar.xz">cygwin-3.6.9-1-x86_64.tar.xz</a>                       21-Apr-2026 15:56      2M
cygwin-3.7.0-0.607.g3e6859192dd0-x86_64.hint">cygwin-3.7.0-0.607.g3e6859192dd0-x86_64.hint</a>       26-Sep-2026 16:02     177
cygwin-3.7.0-0.607.g3e6859192dd0-x86_64.tar.xz">cygwin-3.7.0-0.607.g3e6859192dd0-x86_64.tar.xz</a>     26-Sep-2026 16:02      2M
cygwin-3.7.0-0.608.g2867786d2412-x86_64.hint">cygwin-3.7.0-0.608.g2867786d2412-x86_64.hint</a>       27-Sep-2026 02:50     177
cygwin-3.7.0-0.608.g2867786d2412-x86_64.tar.xz">cygwin-3.7.0-0.608.g2867786d2412-x86_64.tar.xz</a>     27-Sep-2026 02:50      2M
cygwin-3.7.0-0.609.ge8f50ec5b7f9-x86_64.hint">cygwin-3.7.0-0.609.ge8f50ec5b7f9-x86_64.hint</a>       27-Sep-2026 13:13     177
cygwin-3.7.0-0.609.ge8f50ec5b7f9-x86_64.tar.xz">cygwin-3.7.0-0.609.ge8f50ec5b7f9-x86_64.tar.xz</a>     27-Sep-2026 13:13      2M
cygwin-3.7.0-0.613.gdd317d0b2b28-x86_64.hint">cygwin-3.7.0-0.613.gdd317d0b2b28-x86_64.hint</a>       28-Sep-2026 13:41     177
cygwin-3.7.0-0.613.gdd317d0b2b28-x86_64.tar.xz">cygwin-3.7.0-0.613.gdd317d0b2b28-x86_64.tar.xz</a>     28-Sep-2026 13:41      2M
cygwin-3.7.0-0.614.g1bec354a7ea2-x86_64.hint">cygwin-3.7.0-0.614.g1bec354a7ea2-x86_64.hint</a>       29-Sep-2026 00:16     177
cygwin-3.7.0-0.614.g1bec354a7ea2-x86_64.tar.xz">cygwin-3.7.0-0.614.g1bec354a7ea2-x86_64.tar.xz</a>     29-Sep-2026 00:16      2M
cygwin-3.7.0-0.615.g3883fda70d1b-x86_64.hint">cygwin-3.7.0-0.615.g3883fda70d1b-x86_64.hint</a>       29-Sep-2026 06:21     177
cygwin-3.7.0-0.615.g3883fda70d1b-x86_64.tar.xz">cygwin-3.7.0-0.615.g3883fda70d1b-x86_64.tar.xz</a>     29-Sep-2026 06:21      2M
cygwin-3.7.0-0.616.g6fde14c0e24a-x86_64.hint">cygwin-3.7.0-0.616.g6fde14c0e24a-x86_64.hint</a>       29-Sep-2026 06:43     177
cygwin-3.7.0-0.616.g6fde14c0e24a-x86_64.tar.xz">cygwin-3.7.0-0.616.g6fde14c0e24a-x86_64.tar.xz</a>     29-Sep-2026 06:43      2M
cygwin-3.7.0-0.617.g6a16c4bfb658-x86_64.hint">cygwin-3.7.0-0.617.g6a16c4bfb658-x86_64.hint</a>       30-Sep-2026 11:25     177
cygwin-3.7.0-0.617.g6a16c4bfb658-x86_64.tar.xz">cygwin-3.7.0-0.617.g6a16c4bfb658-x86_64.tar.xz</a>     30-Sep-2026 11:24      2M
cygwin-3.7.0-0.618.g8f145421c964-x86_64.hint">cygwin-3.7.0-0.618.g8f145421c964-x86_64.hint</a>       30-Sep-2026 13:43     177
cygwin-3.7.0-0.618.g8f145421c964-x86_64.tar.xz">cygwin-3.7.0-0.618.g8f145421c964-x86_64.tar.xz</a>     30-Sep-2026 13:42      2M
cygwin-3.7.0-0.621.g45db03434ac7-x86_64.hint">cygwin-3.7.0-0.621.g45db03434ac7-x86_64.hint</a>       13-Oct-2026 16:14     177
cygwin-3.7.0-0.621.g45db03434ac7-x86_64.tar.xz">cygwin-3.7.0-0.621.g45db03434ac7-x86_64.tar.xz</a>     13-Oct-2026 16:13      2M
cygwin-3.7.0-0.622.g80df0a2b5d6b-x86_64.hint">cygwin-3.7.0-0.622.g80df0a2b5d6b-x86_64.hint</a>       14-Oct-2026 11:19     177
cygwin-3.7.0-0.622.g80df0a2b5d6b-x86_64.tar.xz">cygwin-3.7.0-0.622.g80df0a2b5d6b-x86_64.tar.xz</a>     14-Oct-2026 11:19      2M
cygwin-3.7.0-0.631.g7fd5f9c932c0-x86_64.hint">cygwin-3.7.0-0.631.g7fd5f9c932c0-x86_64.hint</a>       19-Oct-2026 12:16     177
cygwin-3.7.0-0.631.g7fd5f9c932c0-x86_64.tar.xz">cygwin-3.7.0-0.631.g7fd5f9c932c0-x86_64.tar.xz</a>     19-Oct-2026 12:15      2M
cygwin-3.7.0-0.635.g2ff49b026a9f-x86_64.hint">cygwin-3.7.0-0.635.g2ff49b026a9f-x86_64.hint</a>       24-Oct-2026 19:49     177
cygwin-3.7.0-0.635.g2ff49b026a9f-x86_64.tar.xz">cygwin-3.7.0-0.635.g2ff49b026a9f-x86_64.tar.xz</a>     24-Oct-2026 19:49      2M
cygwin-3.7.0-0.637.g1aeae4f14a45-x86_64.hint">cygwin-3.7.0-0.637.g1aeae4f14a45-x86_64.hint</a>       27-Oct-2026 06:31     177
cygwin-3.7.0-0.637.g1aeae4f14a45-x86_64.tar.xz">cygwin-3.7.0-0.637.g1aeae4f14a45-x86_64.tar.xz</a>     27-Oct-2026 06:31      2M
cygwin-3.7.0-0.645.gb097f95233d2-x86_64.hint">cygwin-3.7.0-0.645.gb097f95233d2-x86_64.hint</a>       30-Oct-2026 09:14     177
cygwin-3.7.0-0.645.gb097f95233d2-x86_64.tar.xz">cygwin-3.7.0-0.645.gb097f95233d2-x86_64.tar.xz</a>     30-Oct-2026 09:14      2M
cygwin-debuginfo/">cygwin-debuginfo/</a>                                  30-Oct-2026 09:16       -
cygwin-devel/">cygwin-devel/</a>                                      30-Oct-2026 09:16       -
cygwin-doc/">cygwin-doc/</a>                                        30-Oct-2026 09:16       -
```
### Additional context

Build failure details:
1. Rebuilding in progress
2. Building Cygwin
3. `trying https://mirrors.kernel.org/sourceware/cygwin/x86_64/release/cygwin/cygwin-3.6.6-1-x86_64.tar.xz`
4. `curl: (22) The requested URL returned error: 404`
5. `error: cannot download cygwin-3.6.6-1-x86_64.tar.xz from any mirror`

It seems to be the same problem as issue https://github.com/NixOS/nixpkgs/issues/479524 : the required cygwin version got deprecated and removed, but with cygwin version 3.6.6-1 being the problem this time.

I couldn't check `https://mirrors.kernel.org/sourceware/cygwin/x86_64/release/cygwin/` directly (it won't load at all in a browser on my side) but a curl confirms that 3.6.6-1 isn't there anymore (c.f. logs)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.05 (Yarara), 26.05.13050.08d3a97586f6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05, nixos-unstable"`
 - nixpkgs: `/nix/store/9k1pca6lb6pjz4lr5ssaq754zvr1vlsd-nixos-26.05/nixos`

### Notify maintainers

@brendanreis

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583774

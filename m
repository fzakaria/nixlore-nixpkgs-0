From: "basdusee" <basdusee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cups-kyocera-ecosys-m552x-p502x: Outdated download link
Date: Tue, 11 Nov 2025 09:40:56 +0000
Message-ID: <460619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460619
X-GitHub-Login: basdusee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The cups-kyocera-ecosys-m552x-p502x uses an outdated link to download PPD drivers for this printers, and therefore it fails to build.

Old link in current package:
https://www.kyoceradocumentsolutions.de/content/download-center/de/drivers/all/Linux_8_1602_ECOSYS_M5521_5526_P5021_5026_zip.download.zip

Should be (new link):
https://www.kyoceradocumentsolutions.de/content/dam/download-center-cf/de/drivers/all/Linux_8_1602_ECOSYS_M5521_5526_P5021_5026_zip.download.zip

### Steps to reproduce

- Build/install cups-kyocera-ecosys-m552x-p502x package with Nix (for example `nix shell --impure nixpkgs#cups-kyocera-ecosys-m552x-p502x` with NIXPKGS_ALLOW_UNFREE but any installation of the package will do)
- Get "failed to build" with curl complaining "cannot download source from any mirror" because the URL has changed.

### Expected behaviour

cups-kyocera-ecosys-m552x-p502x should download and install the ecosys PPD drivers from the right URL

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/y5c6vlzmmasdfkdrpqhh6f8jjahmvjnq-source.drv' failed with exit code 1;
       last 16 log lines:
       >
       > trying https://www.kyoceradocumentsolutions.de/content/download-center/de/drivers/all/Linux_8_1602_ECOSYS_M5521_5526_P5021_5026_zip.download.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 500
       > Warning: Problem : HTTP error. Will retry in 1 second. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 500
       > Warning: Problem : HTTP error. Will retry in 2 seconds. 2 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 500
       > Warning: Problem : HTTP error. Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 500
       > error: cannot download source from any mirror
       For full logs, run:
         nix log /nix/store/y5c6vlzmmasdfkdrpqhh6f8jjahmvjnq-source.drv
error: 1 dependencies of derivation '/nix/store/gqqqgd3p6v88spmvpx6pjhdnxjf24n0c-cups-kyocera-ecosys-m552x-p502x-8.1602.drv' failed to build
```

### Additional context

This is not a big issue, just Kyocera updated their URL structure so the URL and hash need to be updated in the .nix file.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.20251107.6faeb06`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/g9863dnbpnfa7vz8c1s1idwbg7c5j0bb-source`

### Notify maintainers

@mbrgm 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/460619

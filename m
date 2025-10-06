From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calamares-nixos-extensions: Calamares doesn't check for properly set EFI type /boot
Date: Mon, 06 Oct 2025 02:51:17 +0000
Message-ID: <449007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449007
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I believe Calamares is not checking properly if the manually selected /boot partition is configured as type EFI system partition.

### Steps to reproduce

1. Boot and start the GUI installer
2. Get to the partitioning menu
3. Close the installer
4. With the live disk partition manager, create a / partition and a /boot FAT32 partition but do not set the partition to EFI.
5. Go back to installer, select manual partitioning
6. Start install
7. Get a failure (unfortunately the bug reporter tried to paste the entire install text to the pastebin and the important part at the end was not included, another bug maybe)
8. Try to install again, using the command-line
9. Get an error about /boot not being set to an EFI system partition

(That was a couple weeks ago there may be some small details wrong)

### Expected behaviour

"Error: /boot must be an EFI system partition" at the manual partitioning menu in Calamares

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I admit this is technically user error, but a friendly GUI installer could check for the issue before starting the install.

### System metadata

I don't have it running, but the file was nixos-graphical-25.05.810175.b2a3852bd078-x86_64-linux.iso

### Notify maintainers


@vlinkz 

my apologies if it's the wrong package, or actually an Calamares issue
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
GitHub: https://github.com/NixOS/nixpkgs/issues/449007

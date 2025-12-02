From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cups: unable to print after upgrade to 25.11, "A TLS fatal alert has been received"
Date: Tue, 02 Dec 2025 15:46:14 +0000
Message-ID: <467175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467175
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

After upgrading to NixOS 25.11 (CUPS 2.4.14), attempting to add or print to IPPS printers (e.g., Canon TR4700 series) fails with:
```
Unable to connect to <$PrinterIP>:631: A TLS fatal alert has been received
```
### Steps to reproduce
```
$ ipptool ipps://$PrinterIP:631/ipp/print get-printer-attributes.test
ipptool: Unable to connect to "$PrinterIP" on port 631 - A TLS fatal alert has been received.
```
No error printed in 24.05
```
$ /nix/var/nix/profiles/system-833-link/sw/bin/ipptool ipps://$PrinterIP:631/ipp/print get-printer-attributes.test
$
```
### Expected behaviour

Expect no errors when calling ipptool and when printing from CUPS

### Screenshots

_No response_

### Relevant log output
```console
Dec 02 14:35:08 hostname cupsd[610092]: REQUEST localhost - - "POST /admin/ HTTP/1.1" 401 350 CUPS-Add-Modify-Printer successful-ok
Dec 02 14:35:08 hostname cupsd[610092]: Setting Canon_TR4700_series device-uri to "ipps://$PrinterIP:631/ipp/print" (was "dnssd://Canon%20TR4700%20series._ipp._tcp.local/?uuid=00000000-0000-1000-8000-00xyzxyz".)
Dec 02 14:35:08 hostname cupsd[610092]: Setting Canon_TR4700_series printer-is-shared to 0 (was 0.)
Dec 02 14:35:08 hostname cupsd[610092]: Setting Canon_TR4700_series printer-state to 3 (was 3.)
Dec 02 14:35:08 hostname cupsd[610092]: Canon_TR4700_series: Unable to connect to $PrinterIP:631: A TLS fatal alert has been received.
Dec 02 14:35:08 hostname cupsd[610092]: [Client 49] Returning IPP server-error-device-error for CUPS-Add-Modify-Printer (ipp://localhost/printers/Canon_TR4700_series) from localhost.
```
### Additional context

I suspect this was caused by this upstream change: https://github.com/OpenPrinting/cups/pull/1105

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.git.pkgs-4b5b0e8.conf-c50ecf7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `$HOME/src/nix/pkgs`

My system is based on nixpkgs commit: d5b1ebbd1

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/467175

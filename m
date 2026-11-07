From: "thejesh23" <thejesh23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/httpd: logFormat = "none" still writes access.log
Date: Sat, 07 Nov 2026 21:11:29 +0000
Message-ID: <584691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584691
X-GitHub-Login: thejesh23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`logFormat = "none"` is documented to disable access logging entirely, but:

- with `logPerVirtualHost = true` (the default), every virtual host still writes its own access and error log;
- with `logPerVirtualHost = false`, the module emits `CustomLog <logDir>/access.log none`, and Apache treats `none` as a literal format, appending `none` to `access.log` on every request.

Log rotation is turned off for `none`, so these files grow without bound.

### Steps to reproduce

1. `services.httpd.enable = true; services.httpd.logFormat = "none";` (optionally `logPerVirtualHost = false;`)
2. Send a few requests.
3. `cat /var/log/httpd/access*.log`

### Expected behaviour

No access log is written.

### Additional context

Found by reading the module on master (3da79ecf); reproduced in a NixOS VM test. Investigated with AI assistance (Claude Code, claude-opus-5-5) and reviewed by me.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.
- [x] I assert that I have read the automation/AI policy and that this issue report complies with it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584691

From: "thejesh23" <thejesh23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/duckdns: token sent with TLS verification disabled
Date: Sat, 07 Nov 2026 21:11:32 +0000
Message-ID: <584693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584693
X-GitHub-Login: thejesh23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The DuckDNS update script calls `curl -k`, so the account token is sent without verifying the server certificate and can be captured by anyone who can intercept the connection.

### Steps to reproduce

1. See the `curl` call in `nixos/modules/services/misc/duckdns.nix`.

### Expected behaviour

TLS certificates are verified. NixOS ships a CA bundle at the path curl uses by default, so `-k` isn't needed.

### Notify maintainers

@notthebee

### Additional context

Found by reading the module on master (3da79ecf); not reproduced on a NixOS host. Investigated with AI assistance (Claude Code, claude-opus-5-5) and reviewed by me.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.
- [x] I assert that I have read the automation/AI policy and that this issue report complies with it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584693

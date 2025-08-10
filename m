From: "rhnvrm" <rhnvrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/netbird: fix desktop file name pattern
Date: Sun, 10 Aug 2025 14:20:35 +0000
Message-ID: <432535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432535
X-GitHub-Login: rhnvrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The desktop file substitution was looking for 'Name=NetBird' but the actual desktop file contains 'Name=Netbird' (with lowercase 'b').

This caused build failures with the error:
```
substituteStream() in derivation netbird-0.49.0-wrapper-netbird: 
ERROR: pattern Name=NetBird doesn't match anything
```

Fixes #432454

## Testing
- [x] Verified the actual desktop file contains `Name=Netbird`
- [x] Updated substitution pattern to match the correct case
- [x] Commit follows nixpkgs conventions

---
GitHub: https://github.com/NixOS/nixpkgs/pull/432535
base-commit: 315d587a764955f7bb68885226a2294d722bc919

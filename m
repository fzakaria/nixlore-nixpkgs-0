From: "Ruben-C7" <Ruben-C7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustdesk: hash mismatch in source.drv on nixos-unstable
Date: Fri, 02 Oct 2026 12:57:43 +0000
Message-ID: <569440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569440
X-GitHub-Login: Ruben-C7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When building `rustdesk` (version 1.5.0) on `nixos-unstable`, the build fails due to a fixed-output derivation hash mismatch in `source.drv` (specifically after checking out the `libs/hbb_common` submodule).

### Steps to reproduce

```bash
nix build nixpkgs#rustdesk
```

### Error message

```text
source> Submodule path 'libs/hbb_common': checked out '229b904508364c8997aad0fb5af57effac859f60'
source> removing '.git'...
error: hash mismatch in fixed-output derivation '/nix/store/...-source.drv':
       specified: sha256-xuIUWxicsqCJoKRvIDy0YISCHK3qolf1nWS3XMAM3PM=
          got:    sha256-1xa7X+swBIb8Lz3c6m8SeNZAiJWNCUpw+UbdSsMkeSk=
error: Cannot build '...-rustdesk-1.5.0.drv'.
       Reason: 1 dependency failed.
```

### Metadata

- system: `"x86_64-linux"`
- channel: `nixos-unstable`
- package: `pkgs.rustdesk` (1.5.0)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569440

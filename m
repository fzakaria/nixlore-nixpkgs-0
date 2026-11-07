From: "vmbr068" <vmbr068@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] anydesk: update source hashes for re-uploaded 8.1.0 tarballs
Date: Sat, 07 Nov 2026 10:02:02 +0000
Message-ID: <584362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584362
X-GitHub-Login: vmbr068
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AnyDesk re-uploaded the 8.1.0 tarballs in place on 2026-11-03 (`Last-Modified: Tue, 03 Nov 2026 17:11 GMT`) without bumping the version, so both fixed-output derivations now fail with a hash mismatch:

```
error: hash mismatch in fixed-output derivation '...-anydesk-8.1.0-amd64.tar.gz.drv':
         specified: sha256-ImFfGsiqT5qy+nNE44NYvGIp5+C5c7e3+6BISDNgENs=
            got:    sha256-zS5P2eyTHZY7cBW8mQ2Q6M0lXcx9VZZTtpG3Bb6u7IQ=
```

This updates both hashes in `pin.json`. The rebuilt package still reports `8.1.0`.

This affects release-26.05 too, so it should be backported.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux (hash obtained with `nix store prefetch-file`, not built)
- [x] Tested basic functionality of the binary (`anydesk --version`)
- [x] Fits CONTRIBUTING.md

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584362
base-commit: 5d1e75ede9ae1d4c0a5c567a8902b880abcfa468

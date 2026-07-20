From: "xsteadfastx" <xsteadfastx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] makemkv: fetch sources over https
Date: Mon, 20 Jul 2026 09:12:17 +0000
Message-ID: <543776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543776
X-GitHub-Login: xsteadfastx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #543778.

www.makemkv.com now returns HTTP 403 for plain-**http** download requests and serves the tarballs only over **https**. Every mirror URL in the `makemkv` `fetchurl` srcs used `http://`, so the fixed-output derivation can no longer fetch its sources and the build fails.

The tarballs and their content hashes are byte-for-byte identical over https, so only the scheme changes (no hash update needed).

Reproduction on current `master`:
```
$ curl -sSo /dev/null -w '%{http_code}\n' http://www.makemkv.com/download/makemkv-bin-1.18.4.tar.gz
403
$ curl -sSo /dev/null -w '%{http_code}\n' https://www.makemkv.com/download/makemkv-bin-1.18.4.tar.gz
200
```

This also affects released channels; a backport to `release-26.05` (and `release-25.11`) would be worthwhile.

## Things done

- Built on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [x] Verified `NIXPKGS_ALLOW_UNFREE=1 nix-build -A makemkv --impure` fetches both tarballs over https and builds to completion (autopatchelf satisfied). Did not exercise the GUI/`makemkvcon` at runtime (needs optical media).
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Fits CONTRIBUTING.md / pkgs/README.md.
- [x] Follows the automation/AI policy (see disclosure below).

---

**Automation/AI disclosure** (per CONTRIBUTING.md): the root cause was investigated and this URL-scheme change and this PR summary were produced with **Claude Code (Claude Opus 4.8)**, with me as the responsible human in the loop. The change was reviewed and verified by building `makemkv` locally before submission. The commit carries an `Assisted-by:` trailer accordingly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/543776
base-commit: f54cde29dcccfe80be740e37cfaada292fe31479

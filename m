From: "kewiechecki" <kewiechecki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] st: fix build when config.st.conf is set
Date: Wed, 07 Oct 2026 11:44:04 +0000
Message-ID: <571283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571283
X-GitHub-Login: kewiechecki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

st's `postPatch` concatenates a cp command with no trailing newline onto the following fragment, so with `config.st.conf` set the build runs:

```
$ cp /nix/store/…-config.def.h config.def.hsubstituteInPlace config.mk \
   --replace-fail "-lX11 -lutil -lXft" '-lutil `$(PKG_CONFIG) --libs x11 xft`'

cp: unrecognized option '--replace-fail', failing in patchPhase.
```
 The missing newline predates c62aad2e6d3d (#556392), but was harmless until that commit appended a fragment after the Darwin-only one — on Linux nothing previously followed the cp. Only master is affected; the fragment isn't on release-26.05, so no backport is needed.

 Repro on master: `nix-build -E 'with import ./. { config.st.conf = ""; }; st'`

 Tested on x86_64-linux: `st`, `st` with `config.st.conf`, `pkgsStatic.st`, and `pkgsStatic.st` with `config.st.conf all build; nixfmt --check clean`. The last three were failing or untested before.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571283
base-commit: 318f6443481e591fa099c1ec12e3ca56e2e1c1e6

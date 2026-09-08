From: "jfkapcba" <jfkapcba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.05] netexec: fix broken ldap protocol
Date: Tue, 08 Sep 2026 17:26:03 +0000
Message-ID: <561335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561335
X-GitHub-Login: jfkapcba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #561330 to `release-26.05`.

`netexec`'s ldap protocol is broken at runtime: every `nxc ldap …` aborts with
`TypeError: LDAPConnection.__init__() got an unexpected keyword argument 'signing'`.
The impacket override's recorded `hash` does not match the pinned `rev`
(`caba5fac`); since a fetchFromGitHub FOD is content-addressed by its hash and that
output is cached, Nix substitutes a stale impacket 0.13.0 (no `signing` argument)
instead of the intended 0.14.0. Correcting the hash pulls in impacket 0.14.0, which
in turn requires relaxing `certipy-ad`'s `impacket~=0.13.0` constraint.

Cherry-picked cleanly from master; on this branch impacket's consumer is named
`bloodhound-py`, unaffected by the change.

### Verification (on `release-26.05`)

- `nix-build -A netexec` builds green, the 36 upstream tests pass.
- `nixfmt` reports no changes needed.
- `nxc ldap <dc> --users` against a test Samba AD DC now authenticates and
  enumerates users, no `TypeError`.

## Things done

- [x] Built on platform(s): x86_64-linux
- [x] Ran the package's tests (36 passed)

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561335
base-commit: 555cb0f648dd138a7a3c250f4f4928767707c988

From: "LarsArtmann" <LarsArtmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [UPSTREAM_MERGED_FIX] imapclient 4.0.1: starttls() assigns read-only imaplib.IMAP4.file, crashes on python 3.14
Date: Tue, 15 Sep 2026 18:18:01 +0000
Message-ID: <563652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563652
X-GitHub-Login: LarsArtmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

imapclient 4.0.1 is incompatible with python 3.14 on the STARTTLS path: `starttls()` assigns `imaplib.IMAP4.file`, a read-only property since 3.14.

```python
# imapclient/imapclient.py:384-385 (tag 4.0.1, and still current upstream main)
self._imap.sock = tls.wrap_socket(self._imap.sock, ssl_context, self.host)
self._imap.file = self._imap.sock.makefile("rb")   # AttributeError on 3.14
```

```python
# python 3.14 stdlib, imaplib.py:337
@property
def file(self):
    # The old 'file' attribute is no longer used now that we do our own
    # read() and readline() buffering, with which it conflicts.
```

4.0.1 already dropped the `open()` override that broke the plain-connect path on 3.14, but `starttls()` was missed — I checked upstream (mjs/imapclient) main and found no fix and no open report for this.

## Impact

On master this is the default combination: `python3 = python314` (`pkgs/top-level/all-packages.nix:4484`) and `imapclient = 4.0.1`. Any python-3.14 consumer that STARTTLS-upgrades an IMAP connection crashes with `AttributeError: property 'file' of 'IMAP4' object has no setter`.

Concrete case: parsedmarc 11.0.1 (via mailsuite, which auto-calls `starttls()` whenever the server advertises the capability — mailsuite/imap.py) with `imap.ssl = false` against a STARTTLS-advertising server dies at its first IMAP connect. The `ssl = true` (implicit TLS) path is unaffected.

(The same crash class hits the older imapclient 3.1.0 on python 3.14 on every connect, not just STARTTLS — the `open()` override assigned `self.file` too. 3.1.0-based pins are what forced me here.)

## Fix / Proposal

1. Patch `starttls()` to update the 3.14-internal buffer instead: `self._imap._file = self._imap.sock.makefile("rb")` (guarded or harmless on 3.13, where `_file` is also the storage attribute), until
2. an upstream release lands the fix (nothing filed/fixed upstream yet — can report there too if useful).

💘 Generated with Crush

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563652

From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] static-web-server: 2.39.0 -> 2.42.0, handle files from nix store epoch+1
Date: Sun, 19 Apr 2026 15:58:43 +0000
Message-ID: <511468.c4276279073@nixpkgs.nixlore.dev>
In-Reply-To: <511468@nixpkgs.nixlore.dev>
References: <511468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511468#issuecomment-4276279073
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511468 --additional-package nixosTests.static-web-server`
Commit: `6b9a2376c7310cf6d58e9e65557469bf2d3aad59`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- nixosTests.static-web-server
- static-web-server

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- nixosTests.static-web-server
- static-web-server

---

Error logs: `x86_64-linux`

static-web-server
<pre>assertion `left == right` failed
  left: 200
 right: 412

---- tests::handle_not_modified stdout ----

thread &#x27;tests::handle_not_modified&#x27; (8153) panicked at tests/static_files.rs:545:21:
assertion `left == right` failed
  left: 304
 right: 200

failures:
    tests::handle_byte_ranges_if_range_too_old
    tests::handle_not_modified
    tests::handle_precondition

test result: FAILED. 29 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--test static_files`</pre>

---

Error logs: `aarch64-linux`

static-web-server
<pre>assertion `left == right` failed
  left: 304
 right: 200

---- tests::handle_precondition stdout ----

thread &#x27;tests::handle_precondition&#x27; (8185) panicked at tests/static_files.rs:669:21:
assertion `left == right` failed
  left: 200
 right: 412

failures:
    tests::handle_byte_ranges_if_range_too_old
    tests::handle_not_modified
    tests::handle_precondition

test result: FAILED. 29 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.05s

error: test failed, to rerun pass `--test static_files`</pre>

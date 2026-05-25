From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] stdenv: linux: simplify bootstrap by inheriting per-stage packages
Date: Mon, 25 May 2026 06:32:22 +0000
Message-ID: <519965.c4532076037@nixpkgs.nixlore.dev>
In-Reply-To: <519965@nixpkgs.nixlore.dev>
References: <519965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519965#issuecomment-4532076037
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For all stdenv requisites only 6 have changed content:
  DIFF  bash-5.3p9
  DIFF  coreutils-9.11
  DIFF  gcc-15.2.0
  DIFF  glibc-2.42-61
  DIFF  glibc-2.42-61-bin
  DIFF  gnumake-4.4.1
 
 Dfference mostly in build-ids / gcc's PCH checksum
 | Package | Files differing | Per-file delta | What the bytes are |
|---|---|---|---|
| `bash-5.3p9` | 41 (`bash` + loadable builtins) | 20 B | GNU build-id |
| `coreutils-9.11` | 2 | 20 B | GNU build-id |
| `glibc-2.42-61` | many `.so` | 20 B each | GNU build-id |
| `glibc-2.42-61-bin` | 15 | 20 B (static `ldconfig`/`sln`: +62 B of store-path hash that gcc inlined into `.text` as `movabs` immediates — surrounding opcodes byte-identical) | GNU build-id + folded store-path refs || `gnumake-4.4.1` | 1 (`bin/make`) | 20 B | GNU build-id |
| `gcc-15.2.0` | `cc1`, `cc1plus` | 16 B | gcc PCH `executable_checksum` (MD5) |

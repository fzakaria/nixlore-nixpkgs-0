From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Fri, 03 Apr 2026 02:23:48 +0000
Message-ID: <497465.c4181452964@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4181452964
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed the Darwin `nixpkgs-review` failure in the existing single commit.

Root cause:
- `node-gyp` imports Python `ctypes` on Darwin
- our switch to `python3Minimal` removed `_ctypes`, so the `node-pty` rebuild failed on both Darwin systems

Fix in `de72e4171db2`:
- switch the `node-gyp` Python input from `python3Minimal` back to full `python3`

Validation:
- `nix build -L .#t3code`
- confirmed the Darwin evaluation now resolves `python3` in `nativeBuildInputs` instead of `python3Minimal`

I force-pushed the amended single-commit branch just now.

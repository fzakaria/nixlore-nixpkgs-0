From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Fri, 03 Apr 2026 04:09:14 +0000
Message-ID: <497465.c4181727916@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4181727916
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed the latest Darwin `nixpkgs-review` failures in the existing single commit.

Root causes:
- `x86_64-darwin`: `node-gyp` fell over in GYP's Darwin/Xcode detection
- `aarch64-darwin`: `vite build` failed with `getaddrinfo ENOTFOUND localhost`

Fix in `6227ae18bf07`:
- add Darwin-only `xcbuild` and `cctools.libtool` to the build inputs used for the `node-pty` rebuild
- patch `apps/web/vite.config.ts` from `host: "localhost"` to `host: "127.0.0.1"` during `postPatch` to avoid builder-local hostname resolution

Validation:
- `nix build -L .#t3code`
- confirmed the Darwin evaluation now includes `xcbuild` and `cctools` in `nativeBuildInputs`

I force-pushed the amended single-commit branch just now.

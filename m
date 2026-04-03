From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Fri, 03 Apr 2026 04:35:20 +0000
Message-ID: <497465.c4181833947@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4181833947
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed the remaining Darwin `nixpkgs-review` failure in the existing single commit.

Root cause:
- Vite 8 resolves `config.server.host` while preparing client replacements during `vite build`
- with `server.host` unset, that path falls back to a DNS lookup for `localhost`
- on the Darwin sandbox that lookup was failing with `getaddrinfo ENOTFOUND localhost`
- patching only `server.hmr.host` was too narrow; the failing lookup happens earlier from `config.server.host`

Fix:
- patch `apps/web/vite.config.ts` in `postPatch` to set `server.host = "127.0.0.1"`
- keep the earlier `host: "localhost"` -> `"127.0.0.1"` substitution for the HMR block as well

Validation:
- `nix build -L .#t3code`
- `nix build --dry-run --system x86_64-darwin .#t3code`
- `nix build --dry-run --system aarch64-darwin .#t3code`

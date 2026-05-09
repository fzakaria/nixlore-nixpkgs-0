From: "mplibunao" <mplibunao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghui: vendor package-lock.json and auto-regenerate via nix-update
Date: Sat, 09 May 2026 11:52:39 +0000
Message-ID: <518359.c4412454415@nixpkgs.nixlore.dev>
In-Reply-To: <518359@nixpkgs.nixlore.dev>
References: <518359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518359#issuecomment-4412454415
X-GitHub-Login: mplibunao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran `nixpkgs-review pr 518359` on `aarch64-darwin`:

```
Result of nixpkgs-review pr 518359 run on aarch64-darwin

2 packages built:
  ghui
  tests.config-nix-unit
```

No failures, no rebuilds beyond `ghui` itself + the standard test suite. Caveat: I only have aarch64-darwin available locally — if the `npmDepsHash` turns out to be platform-divergent (the prePatch's `npm install --package-lock-only` could in principle resolve different optionalDependencies on Linux), happy to push a follow-up commit with the right hash. `@ofborg build ghui` would surface that quickly.

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Sat, 25 Apr 2026 20:47:20 +0000
Message-ID: <509697.c4320522930@nixpkgs.nixlore.dev>
In-Reply-To: <509697@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#issuecomment-4320522930
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't have to be `bashInteractive` as far as I'm concerned.
Options I see:
- As you identified, we could simply not provide a `devShell` at all and rely on `nix`'s built-in behavior, future legacy. I think this is good enough for now, but let's look at more possibilities.
- Take it from `ci/`, which gets the job done and is still more pure than the current behavior of getting the latest `nixpkgs` flake. I think this could be done relatively hygienically by only adding a `devShellTools` parameter, not a direct dependency on `ci/`.
- Let the user bring their own shell. Boostrap `.devShell` only provides `env.sh` / `env.json`, but no runner, and `nix develop` has some logic to launch the user `SHELL` with it. Imperfect in terms of decoupling, as Nix has to implement logic for each shell type, but perhaps this is manageable and acceptable, assuming shell launching is a decently stable interface in most of them.
- Let the user decide by selecting from multiple attrs
  - `p.devShells.accurate`
  - `p.devShells.with-ci-bash`
  - `p.devShells.with-current-env-bash` (runner with `#!/usr/bin/env bash`)
  - `p.devShells.with-minimal-bootstrap-bash`
  - `p.devShells.with-final-bash`

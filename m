From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igf: init at 1.1.2
Date: Thu, 16 Apr 2026 00:24:36 +0000
Message-ID: <504271.c4256545509@nixpkgs.nixlore.dev>
In-Reply-To: <504271@nixpkgs.nixlore.dev>
References: <504271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504271#issuecomment-4256545509
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for the review, and sorry for all the issues in this PR! D:

Ran into a wall enabling `__structuredAttrs = true`. With structured attrs, `npmDeps` doesn't get exported to subprocesses, so `prefetchNpmDeps` panics looking for it via `env::var_os("npmDeps")`. My current fix is a `export npmDeps` at the top of `postPatch`, which runs just before `npmConfigHook` fires, but feels hacky.

I'm not so experienced in this, but with that in mind, I feel like the real fix belongs in `buildNpmPackage`, moving `npmDeps` from `inherit` into `env` would give it `declare -x` and fix this for all npm packages. But I'm not sure if that's a known limitation, if I'm missing something obvious (quite probable), or if the `postPatch` workaround is just the accepted way.

Also hit a Darwin issue: the installCheck starts the igf server and polls its HTTP API, which requires loading the frida native `.node` binding. On macOS, Hardened Runtime blocks unsigned native binaries from loading in non-interactive build contexts, so the server never responds. I've restricted `doInstallCheck` to Linux for now, the package itself builds and installs fine on Darwin. Is there a known way to handle this for macOS? Skipping the check for Darwin also feels hacky.

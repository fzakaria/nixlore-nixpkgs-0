From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.1.0-unstable-2026-09-16
Date: Fri, 23 Oct 2026 15:26:44 +0000
Message-ID: <506626.c6368420671@nixpkgs.nixlore.dev>
In-Reply-To: <506626@nixpkgs.nixlore.dev>
References: <506626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506626#issuecomment-6368420671
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:

- latest `main`
- Rework config overrides: introduces `services.intel-lpmd.configOverrides`. Which overrides top-level fields of all shipped configs via `xmlstarlet`. This brings better flexibility than previous design. Nested fields under `States` are usually hardware-specific and therefore doesn’t need to be changed for the vast majority of users.
- Added `configFile` option.
- Removed `configFiles` options, as it's merely a thin wrapper around `environment.etc` and is easily confused with `configFile`.

Notes on versioning:

According to upstream changelog there is a new `0.1.1` release without GitHub release or tag. Upstream marks it as "Test release, do not include in any distro release".

However, `0.1.0` is one-year-old and lacks support for some new PTL hardware as well as a bunch of fixes. Since the new experimental features are off by default, I think we should still ship latest git version.

See https://github.com/intel/intel-lpmd/commit/1de3e88f7cf1708360e1ea88a445a70cd7844bc5.

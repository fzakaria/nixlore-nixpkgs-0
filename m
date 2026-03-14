From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Sat, 14 Mar 2026 19:04:49 +0000
Message-ID: <498033.c4061135064@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#issuecomment-4061135064
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lostmsu Thanks for testing this, really appreciate it. I pushed fixes:

1. The wrapper now uses `wrapProgram` to set `DOTNETSDK_WORKLOAD_PACK_ROOTS`, so packs work from `nix shell` / `environment.systemPackages` without needing setup hooks. I also added `workloadPackRoot` to the `buildEnv` paths so packs are physically under `$DOTNET_ROOT/packs/` too.

2. Added `echo "FileBased" > "$metaDir/InstallType"` to the metadata derivation. Warning gone.

3. Fair point about test coverage. The `mkDotnetTest` path sources setup hooks, which masked the issue. Open to ideas on how to best test the direct invocation path. Maybe a simple `runCommand` that calls the wrapper binary without `buildInputs`.

Re: wrapping `dotnet workload install/update/restore` agreed that's worth doing, but I'd rather tackle it separately.

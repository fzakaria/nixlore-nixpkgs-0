From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode: 0.2.33 -> 0.3.22
Date: Sun, 20 Jul 2025 19:35:50 +0000
Message-ID: <426047.c3094727065@nixpkgs.nixlore.dev>
In-Reply-To: <426047@nixpkgs.nixlore.dev>
References: <426047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426047#issuecomment-3094727065
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I already update to this version, and isn't working now:
> 
> 
> 
> ```bash
> 
> ┏━ 1 Errors:
> 
> ┃ error: builder for '/nix/store/sy8qr0drhpb6fvx8da9b5zn7f99j4c67-opencode-node_modules-0.3.22.drv' failed with…
> 
> ┃        last 11 log lines:
> 
> ┃        > Running phase: unpackPhase
> 
> ┃        > unpacking source archive /nix/store/c6m866ydisalrvmns5358q15ddcg7m89-source
> 
> ┃        > source root is source
> 
> ┃        > Running phase: patchPhase
> 
> ┃        > Running phase: updateAutotoolsGnuConfigScriptsPhase
> 
> ┃        > Running phase: buildPhase
> 
> ┃        > bun install v1.2.18 (0d4089ea)
> 
> ┃        > Resolving dependencies
> 
> ┃        > Resolved, downloaded and extracted [108]
> 
> ┃        > error: lockfile had changes, but lockfile is frozen
> 
> ┃        > note: try re-running without --frozen-lockfile and commit the updated lockfile
> 
> ┃        For full logs, run 'nix log /nix/store/sy8qr0drhpb6fvx8da9b5zn7f99j4c67-opencode-node_modules-0.3.22.d…
> 
> ```

This error occurs when a Bun package uses `latest` as its version specifier in `package.json` and a new version for that package is available. Bun then attempts to update the lockfile to incorporate the newest version of that package. I have encountered this issue several times myself. Usually, it gets resolved upstream with a new release that includes an updated lockfile.

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] fetchPnpmDeps: pin SQLite to 3.51.2 to fix hashes broken by the SQLite bump
Date: Sun, 08 Nov 2026 19:57:39 +0000
Message-ID: <580769.rc4507589880@nixpkgs.nixlore.dev>
In-Reply-To: <580769.patch.4a0afecfc79c@nixpkgs.nixlore.dev>
References: <580769@nixpkgs.nixlore.dev> <580769.patch.4a0afecfc79c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580769#discussion_r4507589880
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -52,8 +55,27 @@ in
> [...]
>        filterFlags = lib.map (package: "--filter=${package}") pnpmWorkspaces;
>  
> +      # pnpm 11 writes its store index through `node:sqlite`, which links against the system SQLite.
> +      # Rebuild Node with the pinned SQLite for pnpm and pnpm-fixup-state-db.
> +      pnpm' =
> +        if lib.versionAtLeast pnpm.version "11" then
> +          pnpm.override {
> +            nodejs-slim = pnpm.nodejs-slim.override {

This assumption is only true for nodejs-slim, so packages using nodejs here fail to eval on stable: https://github.com/nix-community/authentik-nix/pull/228/changes/cfd8f1da09cf5f987c7cd95251ed196b3601feb2

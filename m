From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] fetchPnpmDeps: pin SQLite to 3.51.2 to fix hashes broken by the SQLite bump
Date: Mon, 09 Nov 2026 11:59:28 +0000
Message-ID: <580769.rc4512465113@nixpkgs.nixlore.dev>
In-Reply-To: <580769.rc4507589880@nixpkgs.nixlore.dev>
References: <580769@nixpkgs.nixlore.dev> <580769.rc4507589880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580769#discussion_r4512465113
X-GitHub-Login: gepbird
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

Thanks for reporting this regression, fix is at https://github.com/NixOS/nixpkgs/pull/585412.

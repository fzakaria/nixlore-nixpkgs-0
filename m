From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Wed, 26 Aug 2026 11:49:44 +0000
Message-ID: <556271.rc3862411284@nixpkgs.nixlore.dev>
In-Reply-To: <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r3862411284
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
> @@ -122,3 +121,50 @@ pnpmConfigHook() {
> [...]
> +        # then the store path component is "...-node_modules" and no
> +        # /node_modules/ component exists to anchor on. Anchoring on
> +        # "${!output}" is not a substitute, since a store path can contain
> +        # fnmatch metacharacters. Both names are pnpm's own, which is what
> +        # makes a bare name match safe here.
> +        find "${!output}" \
> +            \( -name .modules.yaml -o -name .pnpm-workspace-state-v1.json \) \
> +            -delete

```suggestion
        # Delete impure files. Contains references to build dir and wall clock timestamp.
        find "${!output}" \
            \( -name .modules.yaml -o -name .pnpm-workspace-state-v1.json \) \
            -delete
```

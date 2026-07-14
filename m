From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-duo: 8.89.0 -> 9.3.0
Date: Tue, 14 Jul 2026 00:04:24 +0000
Message-ID: <541308.rc3575148291@nixpkgs.nixlore.dev>
In-Reply-To: <541308.patch.134a578a79a9@nixpkgs.nixlore.dev>
References: <541308@nixpkgs.nixlore.dev> <541308.patch.134a578a79a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541308#discussion_r3575148291
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-duo/package.nix b/pkgs/by-name/gi/gitlab-duo/package.nix
> @@ -1,65 +1,148 @@
> [...]
> +
> +    dontConfigure = true;
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
> +      bun install \

when running `nixpkgs-review` I hit an error on the bun install:

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/l1gv3n4pbnkwl8lpb23n4hp5a148g9gp-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
[0m[1mbun install [0m[2mv1.3.13 (bf2e2cec)[0m
[31merror[0m[2m: [0m[1mFail extracting tarball for "@esbuild/win32-arm64"[0m
[31merror[0m[2m: [0m[1mFail extracting tarball from [1m@esbuild/win32-arm64[0m[0m
```

I am on linux though

From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Thu, 11 Dec 2025 15:19:34 +0000
Message-ID: <437073.rc2611001935@nixpkgs.nixlore.dev>
In-Reply-To: <437073.patch.f866bd2dba57@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.patch.f866bd2dba57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2611001935
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtraefikplugin/default.nix b/pkgs/build-support/fetchtraefikplugin/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    extension = "zip";
> +    stripRoot = false;
> +    postFetch = ''
> +      export tmpdir=$(mktemp -d)
> +      mv $out/${moduleName}@v${version}/* $out/${moduleName}@v${version}/.* $tmpdir
> +      rm -rf $out/${provider}
> +      mkdir -p "$out/src/${moduleName}"
> +      mv -t "$out/src/${moduleName}" $tmpdir/* $tmpdir/.*

I'm not sure if this changed or each plugin may be different, but this postFetch failed for me as the zip file did not have the expected structure. I was using https://plugins.traefik.io/plugins/66b63d12d29fd1c421b503f5/oidc-authentication

This fixed it:
```suggestion
      mkdir -p "$out/src/${provider}/${owner}"
      mv $out/${owner}-${plugin}-* "$out/src/${moduleName}"
```

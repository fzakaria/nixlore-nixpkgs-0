From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysboard: init at 0-unstable-2025-11-23
Date: Fri, 29 May 2026 23:01:22 +0000
Message-ID: <524714.rc3327316698@nixpkgs.nixlore.dev>
In-Reply-To: <524714.patch.c8e5c8781b2a@nixpkgs.nixlore.dev>
References: <524714@nixpkgs.nixlore.dev> <524714.patch.c8e5c8781b2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524714#discussion_r3327316698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysboard/package.nix b/pkgs/by-name/sy/sysboard/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    echo '#define GIT_COMMIT_MESSAGE "${finalAttrs.src.rev}"' >> src/git_info.hpp
> +    echo '#define GIT_COMMIT_DATE "${lib.removePrefix "0-unstable-" finalAttrs.version}"' >> src/git_info.hpp
> +
> +    runHook postConfigure
> +  '';

```suggestion
  preConfigure = ''
    echo '#define GIT_COMMIT_MESSAGE "${finalAttrs.src.rev}"' >> src/git_info.hpp
    echo '#define GIT_COMMIT_DATE "${lib.removePrefix "0-unstable-" finalAttrs.version}"' >> src/git_info.hpp
  '';
```

From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.14 -> 0.1.18
Date: Fri, 08 Aug 2025 15:41:21 +0000
Message-ID: <432020.rc2263309470@nixpkgs.nixlore.dev>
In-Reply-To: <432020.patch.7ddd9ce3dd8b@nixpkgs.nixlore.dev>
References: <432020@nixpkgs.nixlore.dev> <432020.patch.7ddd9ce3dd8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432020#discussion_r2263309470
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -8,23 +8,33 @@
> [...]
> +  prePatch = ''
> +    cp ${./package-lock.json} package-lock.json
> +  '';
> +
>    preConfigure = ''
>      mkdir -p packages/generated
> -    echo "export const GIT_COMMIT_INFO = { commitHash: '${finalAttrs.src.rev}' };" > packages/generated/git-commit.ts
> +    echo "export const GIT_COMMIT_INFO = { commitHash: '${upstreamSrc.rev}' };" > packages/generated/git-commit.ts

```suggestion
    echo "export const GIT_COMMIT_INFO = { commitHash: '$(cat COMMIT)' };" > packages/generated/git-commit.ts
```

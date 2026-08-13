From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-privacy: patch Python 3.14 incompatibility
Date: Thu, 13 Aug 2026 11:21:03 +0000
Message-ID: <552228.rc3774869785@nixpkgs.nixlore.dev>
In-Reply-To: <552228.patch.0057ba7cf74d@nixpkgs.nixlore.dev>
References: <552228@nixpkgs.nixlore.dev> <552228.patch.0057ba7cf74d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552228#discussion_r3774869785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-privacy/package.nix b/pkgs/by-name/gi/git-privacy/package.nix
> @@ -13,39 +13,47 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
> [...]
> -    "gitprivacy"
> -  ];
> +  pythonImportsCheck = [ "gitprivacy" ];
>  
>    meta = {
>      description = "Tool to redact Git author and committer dates";
>      homepage = "https://github.com/EMPRI-DEVOPS/git-privacy";
> +    changelog = "https://github.com/EMPRI-DEVOPS/git-privacy/releases/tag/${finalAttrs.src.rev}";

```suggestion
    changelog = "https://github.com/EMPRI-DEVOPS/git-privacy/releases/tag/${finalAttrs.src.tag}";
```

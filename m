From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nim: huge refactor of versioning
Date: Sun, 30 Nov 2025 15:49:21 +0000
Message-ID: <461756.rc2573993888@nixpkgs.nixlore.dev>
In-Reply-To: <461756@nixpkgs.nixlore.dev>
References: <461756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461756#discussion_r2573993888
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-nim-package.nix b/pkgs/build-support/build-nim-package.nix
> @@ -110,27 +108,31 @@ let
> [...]
> -            }
> -          else if requiredNimVersion == 2 then
> -            {
> -              depsBuildBuild = [ nim_builder ] ++ depsBuildBuild;
> -              nativeBuildInputs = [ nim2 ] ++ nativeBuildInputs;
> -            }
> +          #TODO: Remove at 26.11
> +          if args ? requiredNimVersion

```suggestion
          if args ? requiredNimVersion then
```

oop

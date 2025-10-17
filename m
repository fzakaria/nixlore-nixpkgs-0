From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/eval/compare/maintainers: first-class by-name support
Date: Fri, 17 Oct 2025 13:50:04 +0000
Message-ID: <452566.rc2440099564@nixpkgs.nixlore.dev>
In-Reply-To: <452566.patch.f33892fcc984@nixpkgs.nixlore.dev>
References: <452566@nixpkgs.nixlore.dev> <452566.patch.f33892fcc984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452566#discussion_r2440099564
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -11,21 +11,29 @@ let
>  
>    changedpaths = lib.importJSON changedpathsjson;
>  
> -  anyMatchingFile = filename: lib.any (changed: changed == filename) changedpaths;
> +  anyMatchingFile = filename: lib.any (changed: lib.hasPrefix filename changed) changedpaths;

```suggestion
  anyMatchingFile = filename: lib.any (lib.hasPrefix filename) changedpaths;
```

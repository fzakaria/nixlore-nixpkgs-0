From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fetchgit: give `leaveDotGit`, `nonConeMode`, and `sparseCheckout` a default value `null`
Date: Sun, 16 Nov 2025 14:39:18 +0000
Message-ID: <462032.rc2531998771@nixpkgs.nixlore.dev>
In-Reply-To: <462032.patch.ea1e4d73d84b@nixpkgs.nixlore.dev>
References: <462032@nixpkgs.nixlore.dev> <462032.patch.ea1e4d73d84b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462032#discussion_r2531998771
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -66,7 +66,7 @@ lib.makeOverridable (
>              # when rootDir is specified, avoid invalidating the result when rev changes
>              append = if rootDir != "" then "-${lib.strings.sanitizeDerivationName rootDir}" else "";
>            },
> -          leaveDotGit ? deepClone || fetchTags,
> +          leaveDotGit ? null,

Should we add documentation here to clarify that setting this to null defaults:


```suggestion
          # When null, will default to: `deepClone || fetchTags`
          leaveDotGit ? null,
```

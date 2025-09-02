From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourceHanPackages: move packages to toplevel only
Date: Tue, 02 Sep 2025 20:18:02 +0000
Message-ID: <437190.rc2317067082@nixpkgs.nixlore.dev>
In-Reply-To: <437190.patch.b0c0edfd73e4@nixpkgs.nixlore.dev>
References: <437190@nixpkgs.nixlore.dev> <437190.patch.b0c0edfd73e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437190#discussion_r2317067082
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11156,7 +11156,7 @@ with pkgs;
>      pretendard-std
>      ;
>  
> -  sourceHanPackages = dontRecurseIntoAttrs (callPackage ../data/fonts/source-han { });
> +  sourceHanPackages = recurseIntoAttrs (callPackage ../data/fonts/source-han { });

Seems like `sourceHanPackages` are not even showing up on NixOS search right now.

I'll suggest to remove this line and change the below to:

```
inherit (callPackage ../data/fonts/source-han { }) source-han-sans source-han-serif ...;
```

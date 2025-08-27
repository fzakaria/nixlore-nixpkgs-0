From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.packagesFromDirectoryRecursive: default to newScope from callPackage
Date: Wed, 27 Aug 2025 07:28:11 +0000
Message-ID: <437426.rc2303116529@nixpkgs.nixlore.dev>
In-Reply-To: <437426.patch.562acd3fb9b4@nixpkgs.nixlore.dev>
References: <437426@nixpkgs.nixlore.dev> <437426.patch.562acd3fb9b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437426#discussion_r2303116529
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -424,7 +424,7 @@ in
>      in
>      {
>        callPackage,
> -      newScope ? throw "lib.packagesFromDirectoryRecursive: newScope wasn't passed in args",
> +      newScope ? (callPackage ({ newScope }: { inherit newScope; }) { }).newScope,

Actually, we can also default to null here, we just mustn't throw:


```suggestion
      newScope ? null,
```

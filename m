From: "FelixLusseau" <FelixLusseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira-sans: remove __MACOSX folder causing conflicts
Date: Sat, 28 Mar 2026 12:17:44 +0000
Message-ID: <501413.rc3004769269@nixpkgs.nixlore.dev>
In-Reply-To: <501413.patch.e49bc5754416@nixpkgs.nixlore.dev>
References: <501413@nixpkgs.nixlore.dev> <501413.patch.e49bc5754416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501413#discussion_r3004769269
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fira-sans/package.nix b/pkgs/by-name/fi/fira-sans/package.nix
> @@ -21,6 +21,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      stripRoot = false;
>    };
>  
> +  postInstall = ''
> +    rm -r "__MACOSX"

```suggestion
    rm -rf "__MACOSX"
```

Shouldn't it be better to use `rm -rf` instead of `rm -r` in the case of the upstream deletes this folder ?

`rm -rf` doesn't throw an error if the file or folder to delete doesn't exist.

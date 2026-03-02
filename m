From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add type signature to some of the functions and normalize existing ones
Date: Mon, 02 Mar 2026 18:29:29 +0000
Message-ID: <495873.rc2874013476@nixpkgs.nixlore.dev>
In-Reply-To: <495873.patch.6acae46c846b@nixpkgs.nixlore.dev>
References: <495873@nixpkgs.nixlore.dev> <495873.patch.6acae46c846b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495873#discussion_r2874013476
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -326,6 +316,16 @@ in
>      `directory`
>      : The directory to read package files from.
>  
> +    # Type
> +
> +    ```
> +    packagesFromDirectoryRecursive :: {
> +      callPackage :: Path -> {} -> a,

```suggestion
      callPackage :: Path -> AttrSet -> Derivation,
```

To make it consistent with the rest. Otherwise the `{}` could be interpreted as the empty set.

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yafc-ce: 2.14.0 -> 2.16.0
Date: Sat, 01 Nov 2025 15:12:16 +0000
Message-ID: <455893.rc2483761080@nixpkgs.nixlore.dev>
In-Reply-To: <455893.patch.1cd12cc17e83@nixpkgs.nixlore.dev>
References: <455893@nixpkgs.nixlore.dev> <455893.patch.1cd12cc17e83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455893#discussion_r2483761080
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yafc-ce/package.nix b/pkgs/by-name/ya/yafc-ce/package.nix
> @@ -12,13 +12,13 @@ let
> [...]
> +  version = "2.16.0";
>  
>    src = fetchFromGitHub {
>      owner = "shpaass";
>      repo = "yafc-ce";
> -    rev = finalAttrs.version;
> -    hash = "sha256-EbVPPSci4AziF+n/8pIa9M44WEUj+vvEOQqu3HJ6aNQ=";
> +    rev = "v${finalAttrs.version}";

Since you explicitly mentioned they are using tags:


```suggestion
    tag = "v${finalAttrs.version}";
```

This prevents accidentally checking out a branch with the same name.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gbenchmark: 1.9.4 -> 1.9.5
Date: Tue, 28 Apr 2026 23:00:39 +0000
Message-ID: <513146.rc3157712108@nixpkgs.nixlore.dev>
In-Reply-To: <513146.patch.986ea4894558@nixpkgs.nixlore.dev>
References: <513146@nixpkgs.nixlore.dev> <513146.patch.986ea4894558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513146#discussion_r3157712108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gb/gbenchmark/package.nix b/pkgs/by-name/gb/gbenchmark/package.nix
> @@ -26,6 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [ gtest ];
>  
> +  nativeCheckInputs = lib.optional (
> +    stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu
> +  ) glibcLocales;
> +

```suggestion
```
We only need the env.

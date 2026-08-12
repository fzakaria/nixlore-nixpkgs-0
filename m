From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flycast: fix darwin build
Date: Wed, 12 Aug 2026 17:59:57 +0000
Message-ID: <547070.rc3769001569@nixpkgs.nixlore.dev>
In-Reply-To: <547070.patch.eb780ffedb8a@nixpkgs.nixlore.dev>
References: <547070@nixpkgs.nixlore.dev> <547070.patch.eb780ffedb8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547070#discussion_r3769001569
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flycast/package.nix b/pkgs/by-name/fl/flycast/package.nix
> @@ -29,32 +30,57 @@ stdenv.mkDerivation (finalAttrs: {
>      fetchSubmodules = true;
>    };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [

```suggestion
  patches = [
```

Making it unconditional helps catching patch failures during updates (given that ofborg rarely builds darwin stuffs)

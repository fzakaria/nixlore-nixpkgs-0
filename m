From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns: enable darwin builds
Date: Fri, 17 Jul 2026 14:31:57 +0000
Message-ID: <542674.rc3603922004@nixpkgs.nixlore.dev>
In-Reply-To: <542674.patch.99d6de7edc7d@nixpkgs.nixlore.dev>
References: <542674@nixpkgs.nixlore.dev> <542674.patch.99d6de7edc7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542674#discussion_r3603922004
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdns/package.nix b/pkgs/by-name/pd/pdns/package.nix
> @@ -61,26 +63,28 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.enableFeature true "reproducible")
>      (lib.enableFeature true "tools")
>      (lib.enableFeature true "ixfrdist")
> -    (lib.enableFeature true "systemd")
> +    (lib.enableFeature stdenv.hostPlatform.isLinux "systemd")

```suggestion
    (lib.enableFeature (lib.meta.availableOn stdenv.hostPlatform systemd) "systemd")
```

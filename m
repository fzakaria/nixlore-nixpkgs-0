From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: disable yjit on cross
Date: Wed, 08 Oct 2025 15:22:07 +0000
Message-ID: <449938.rc2414240843@nixpkgs.nixlore.dev>
In-Reply-To: <449938.patch.4fce4c99f7b6@nixpkgs.nixlore.dev>
References: <449938@nixpkgs.nixlore.dev> <449938.patch.4fce4c99f7b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449938#discussion_r2414240843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -59,9 +59,11 @@ let
>        ver = version;
>        atLeast31 = lib.versionAtLeast ver.majMin "3.1";
>        atLeast32 = lib.versionAtLeast ver.majMin "3.2";
> +      isCross = (stdenv.buildPlatform != stdenv.hostPlatform);

```suggestion
      isCross = stdenv.buildPlatform != stdenv.hostPlatform;
```

From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcr_3: fix build on musl
Date: Tue, 15 Sep 2026 20:05:58 +0000
Message-ID: <560695.rc4019733320@nixpkgs.nixlore.dev>
In-Reply-To: <560695.patch.c0e07fbc6d63@nixpkgs.nixlore.dev>
References: <560695@nixpkgs.nixlore.dev> <560695.patch.c0e07fbc6d63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560695#discussion_r4019733320
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcr_3/package.nix b/pkgs/by-name/gc/gcr_3/package.nix
> @@ -88,6 +88,9 @@ stdenv.mkDerivation (finalAttrs: {
>    ]
>    ++ lib.optionals (!systemdSupport) [
>      "-Dsystemd=disabled"
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isMusl) [

```suggestion
  ++ lib.optionals stdenv.hostPlatform.isMusl [
```

Nit, feel free to ignore

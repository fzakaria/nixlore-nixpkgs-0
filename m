From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conmon: fix static build
Date: Mon, 12 Oct 2026 01:37:24 +0000
Message-ID: <569510.rc4244078857@nixpkgs.nixlore.dev>
In-Reply-To: <569510.patch.d49a3bd88c73@nixpkgs.nixlore.dev>
References: <569510@nixpkgs.nixlore.dev> <569510.patch.d49a3bd88c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569510#discussion_r4244078857
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conmon/package.nix b/pkgs/by-name/co/conmon/package.nix
> @@ -47,7 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
>    # manpage requires building the vendored go-md2man
>    makeFlags = [
>      "bin/conmon"
> -  ];
> +  ]
> +  ++ lib.optional stdenv.hostPlatform.isStatic "DISABLE_SYSTEMD=1";

Logically, shouldn't it also check `lib.meta.availableOn stdenv.hostPlatform systemdMinimal`? (Let's say there are non-static platforms that for some reason don't support systemd. They should probably also use this flag?)

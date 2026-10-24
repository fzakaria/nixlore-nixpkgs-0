From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.rshim-user-space: fix build
Date: Sat, 24 Oct 2026 03:06:46 +0000
Message-ID: <575373.rc4365776694@nixpkgs.nixlore.dev>
In-Reply-To: <575373.patch.9f45413d781d@nixpkgs.nixlore.dev>
References: <575373@nixpkgs.nixlore.dev> <575373.patch.9f45413d781d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575373#discussion_r4365776694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rshim-user-space/package.nix b/pkgs/by-name/rs/rshim-user-space/package.nix
> @@ -91,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
>            perl
>            procps
>            pv
> -          systemd
> +          (if systemdSupport then systemd else null)

Please use lib.optional like normally

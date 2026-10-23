From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove obsolete x86_64-darwin code
Date: Fri, 23 Oct 2026 18:42:13 +0000
Message-ID: <572291.rc4363079567@nixpkgs.nixlore.dev>
In-Reply-To: <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
References: <572291@nixpkgs.nixlore.dev> <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572291#discussion_r4363079567
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inform7/package.nix b/pkgs/by-name/in/inform7/package.nix
> @@ -44,7 +44,6 @@ stdenv.mkDerivation {
>      platforms = lib.platforms.unix;
>      # never built on aarch64-darwin since first introduction in nixpkgs
>      broken =
> -      (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
> -      || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
> +      stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);

This should probably be updated to package the GPLv3 releases at https://github.com/ganelson/inform.

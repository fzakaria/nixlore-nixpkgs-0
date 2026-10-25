From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove obsolete x86_64-darwin code
Date: Sun, 25 Oct 2026 02:07:14 +0000
Message-ID: <572291.rc4369315679@nixpkgs.nixlore.dev>
In-Reply-To: <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
References: <572291@nixpkgs.nixlore.dev> <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572291#discussion_r4369315679
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nusmv/package.nix b/pkgs/by-name/nu/nusmv/package.nix
> @@ -9,24 +9,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        }
> -      else if isx86_64 && isDarwin then
> -        {
> -          url = "https://nusmv.fbk.eu/distrib/${finalAttrs.version}/NuSMV-${finalAttrs.version}-macos-universal.tar.xz";
> -          sha256 = "098wllv4yx284qv9nsi8kd5pgh10cr1hig01a1p2rxgfmrki52wm";
> -        }
> -      else
> -        throw "only linux and mac x86_64 are currently supported"

This is not correct. The upstream binary is a universal binary, so aarch64-darwin is actually supported. I’ll include this in my follow-up PR. I suspect aarch64-linux would also work if this were built from source, but I’m not going to go that far.

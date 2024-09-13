From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Fri, 13 Sep 2024 20:51:08 +0000
Message-ID: <341215.rc1759504394@nixpkgs.nixlore.dev>
In-Reply-To: <341215.rc1755158439@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.rc1755158439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1759504394
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix b/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix
> @@ -24,13 +24,17 @@ stdenv.mkDerivation rec {
>      make install DESTDIR=$out PREFIX=/
>    '';
>  
> +  # FIXME: Should only be enabled on xen 4.18+. It is also possible to make this detection in makefile,

I'll hardcode some of similar version check results, I don't think it is worth to support those.

Still it would be better if upstream performed those checks using pkg-config, and not using `ls /usr/includes/xen/xs.h` etc

From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Wed, 11 Sep 2024 16:45:38 +0000
Message-ID: <341215.rc1755158439@nixpkgs.nixlore.dev>
In-Reply-To: <341215.patch.c781c8eeaab5@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.patch.c781c8eeaab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1755158439
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix b/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix
> @@ -24,13 +24,17 @@ stdenv.mkDerivation rec {
>      make install DESTDIR=$out PREFIX=/
>    '';
>  
> +  # FIXME: Should only be enabled on xen 4.18+. It is also possible to make this detection in makefile,

How much of an issue is this? Qubes has recently updated to 4.19, and it'd be a really bad idea to pin these packages to `xenPackages.xen_4_XX`. I'm not sure we need a complicated version check.

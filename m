From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: include xenfv patch
Date: Sun, 16 Aug 2026 10:17:44 +0000
Message-ID: <553275.rc3791508552@nixpkgs.nixlore.dev>
In-Reply-To: <553275.patch.d76ba8a38920@nixpkgs.nixlore.dev>
References: <553275@nixpkgs.nixlore.dev> <553275.patch.d76ba8a38920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553275#discussion_r3791508552
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
> @@ -287,7 +287,8 @@ stdenv.mkDerivation (finalAttrs: {
>      # https://lists.gnu.org/archive/html/qemu-devel/2026-07/msg08469.html
>      ./fix-tls-tests-without-tasn1.patch
>    ]
> -  ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch;
> +  ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch
> +  ++ lib.optional xenSupport ./xenfv.patch;

There are alternative ways to include this patch. I can add a gate for versions 11 and above, as this doesn't affect older versions of QEMU, or I can add it unconditionally, as it is a very small patch. Let me know what you'd prefer, @alyssais.

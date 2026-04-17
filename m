From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.22.7 -> 4.23.5
Date: Fri, 17 Apr 2026 12:20:49 +0000
Message-ID: <508984.rc3100200116@nixpkgs.nixlore.dev>
In-Reply-To: <508984.patch.25d772c2f32e@nixpkgs.nixlore.dev>
References: <508984@nixpkgs.nixlore.dev> <508984.patch.25d772c2f32e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508984#discussion_r3100200116
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -246,6 +251,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ]
>    ++ optional enableLibunwind "--with-libunwind"
>    ++ optional enableProfiling "--with-profiling-data"
> +  ++ optional stdenv.hostPlatform.isLinux "--with-systemd"

> Samba 4.23 has a build script regression that no longer auto-detects systemd libraries. I intend to raise this with Samba's bugzilla.

Could you make please the effort and post there an issue? I believe it too can be solved easily with a patch. Adding this option here (almost) unconditionally, will cause users of [fini{x,t}](https://github.com/finix-community/finix) a small inconvenience.

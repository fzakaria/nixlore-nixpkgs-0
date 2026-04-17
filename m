From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.22.7 -> 4.23.5
Date: Fri, 17 Apr 2026 23:21:42 +0000
Message-ID: <508984.rc3103828675@nixpkgs.nixlore.dev>
In-Reply-To: <508984.rc3100200116@nixpkgs.nixlore.dev>
References: <508984@nixpkgs.nixlore.dev> <508984.rc3100200116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508984#discussion_r3103828675
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -246,6 +251,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ]
>    ++ optional enableLibunwind "--with-libunwind"
>    ++ optional enableProfiling "--with-profiling-data"
> +  ++ optional stdenv.hostPlatform.isLinux "--with-systemd"

Yes, I will fix this so it continues to work for finix/finit.

I have started the process to file Samba bugs, which begins with me emailing to request a Bugzilla account.

I'd rather not block on that, so I've updated the PR to fix the systemd detection, rather than unconditionally enable it.

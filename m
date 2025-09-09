From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: replace `systemd` with `systemdLibs`
Date: Tue, 09 Sep 2025 17:37:06 +0000
Message-ID: <441288.rc2334324078@nixpkgs.nixlore.dev>
In-Reply-To: <441288.rc2334263072@nixpkgs.nixlore.dev>
References: <441288@nixpkgs.nixlore.dev> <441288.rc2334263072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441288#discussion_r2334324078
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -170,7 +170,7 @@ stdenv.mkDerivation rec {
>        libdbusmenu
>        wayland
>      ]
> -    ++ lib.optional withTTS speechd-minimal
> +    ++ lib.optionals withTTS [ speechd-minimal ]

I usually prefer using lib.optionals when dealing with list. If you don't like it, I can revert it or move it in its own commit.

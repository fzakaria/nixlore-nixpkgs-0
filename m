From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4-{mac,qt,qt5}: enable mac gui
Date: Sat, 21 Mar 2026 12:33:55 +0000
Message-ID: <500850.rc2969535519@nixpkgs.nixlore.dev>
In-Reply-To: <500850.patch.2cb9c37ad3a6@nixpkgs.nixlore.dev>
References: <500850@nixpkgs.nixlore.dev> <500850.patch.2cb9c37ad3a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500850#discussion_r2969535519
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
> @@ -162,9 +175,10 @@ stdenv.mkDerivation (finalAttrs: {
>      libpthread-stubs
>    ]
>    ++ optionals enableSystemd [ systemd ]
> -  ++ optionals stdenv.hostPlatform.isLinux [ inotify-tools ];
> +  ++ optionals stdenv.hostPlatform.isLinux [ inotify-tools ]
> +  ++ optionals enableMac [ libiconv ];

libiconv is provided by the stdenv on Darwin. It shouldn’t be necessary to add it to `buildInputs`.

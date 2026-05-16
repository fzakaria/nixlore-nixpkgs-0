From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: fix signing on darwin
Date: Sat, 16 May 2026 11:42:38 +0000
Message-ID: <513225.rc3252749453@nixpkgs.nixlore.dev>
In-Reply-To: <513225.rc3249006411@nixpkgs.nixlore.dev>
References: <513225@nixpkgs.nixlore.dev> <513225.rc3249006411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513225#discussion_r3252749453
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -836,6 +837,7 @@ stdenv.mkDerivation (
>        perl
>        pkg-config
>      ]
> +    ++ optionals stdenv.hostPlatform.isDarwin [ darwin.sigtool ]

Why not using `autoSignDarwinBinariesHook`?

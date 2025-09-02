From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mpdris2: modernize
Date: Tue, 02 Sep 2025 08:15:33 +0000
Message-ID: <439442.rc2315288938@nixpkgs.nixlore.dev>
In-Reply-To: <439442.patch.6d5fec5fdd5c@nixpkgs.nixlore.dev>
References: <439442@nixpkgs.nixlore.dev> <439442.patch.6d5fec5fdd5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439442#discussion_r2315288938
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpdris2/package.nix b/pkgs/by-name/mp/mpdris2/package.nix
> @@ -40,21 +40,25 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>      mpd2
>      mutagen
>      pygobject3
>    ];
>  
> +  dontWrapGApps = true;
> +
> +  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];

I'm not familiar with this wrapper. But how is that not the default? Because you've set `dontWrapGApps` to `true`?

Could you maybe add a short comment explaining this gymnastic?

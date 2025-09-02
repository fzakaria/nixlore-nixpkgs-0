From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mpdris2: modernize
Date: Tue, 02 Sep 2025 08:22:02 +0000
Message-ID: <439442.rc2315308759@nixpkgs.nixlore.dev>
In-Reply-To: <439442.rc2315288938@nixpkgs.nixlore.dev>
References: <439442@nixpkgs.nixlore.dev> <439442.rc2315288938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439442#discussion_r2315308759
X-GitHub-Login: acid-bong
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

~~maybe I should've linked that part of the manual, but anyway~~ already linked
https://github.com/NixOS/nixpkgs/blob/9dffc88331b751c85bfd89c89eecf879e284e90d/pkgs/by-name/ur/urh/package.nix#L60-L69

i guess it's common for such builders (that use makeWrapper under the hood) to disable wrapping hooks and add their args to the common ones

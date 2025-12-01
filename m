From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] eaglemode: 0.96.2 -> 0.96.3, modernise
Date: Mon, 01 Dec 2025 03:09:54 +0000
Message-ID: <448527.rc2575492944@nixpkgs.nixlore.dev>
In-Reply-To: <448527.patch.682274cb0c39@nixpkgs.nixlore.dev>
References: <448527@nixpkgs.nixlore.dev> <448527.patch.682274cb0c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448527#discussion_r2575492944
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eaglemode/package.nix b/pkgs/by-name/ea/eaglemode/package.nix
> @@ -32,18 +32,22 @@
> [...]
>    # Fixes "Error: No time zones found." on the clock
>    postPatch = ''
> -    substituteInPlace src/emClock/emTimeZonesModel.cpp --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
> +    substituteInPlace src/emClock/emTimeZonesModel.cpp \
> +      --replace-warn "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
> +
> +    substituteInPlace makers/emPdf.maker.pm \
> +      --replace-warn gtk+-2.0 gtk+-3.0

Not sure how you would just substitute it for gtk3. Does this really work???

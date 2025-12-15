From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: showtime
Date: Mon, 15 Dec 2025 11:54:04 +0000
Message-ID: <469081.c3655220417@nixpkgs.nixlore.dev>
In-Reply-To: <469081@nixpkgs.nixlore.dev>
References: <469081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469081#issuecomment-3655220417
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> learn how other projects do it

This is not perfect but provides some candidates:

    cat <(grep buildPythonApplication pkgs/by-name/*/*/* 2>/dev/null) <(grep meson pkgs/by-name/*/*/* 2>/dev/null) | cut -d : -f 1 | sort | uniq -c | grep 4

interestingly just like the upstream flatpak, addwater, adwsteamgtk, alpaca and appeditor also all doesn't ship pyc files - so perhaps this is 'normal'? It's interesting that it's different from Debian, though.

I would be OK with 'fixing' this by removing the stray `lib/python3.13/site-packages/showtime/__pycache__/__init__.cpython-313.pyc` created by `pythonImportsCheck`, though it does feel like a bit of a hack.

From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termcap: fix build with gcc15
Date: Mon, 12 Jan 2026 05:27:22 +0000
Message-ID: <478354.rc2680912291@nixpkgs.nixlore.dev>
In-Reply-To: <478354.rc2675688951@nixpkgs.nixlore.dev>
References: <478354@nixpkgs.nixlore.dev> <478354.rc2675688951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478354#discussion_r2680912291
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termcap/package.nix b/pkgs/by-name/te/termcap/package.nix
> @@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/msys2/MINGW-packages/raw/c6691ad1bd9d4c6823a18068ca0683c3e32ea005/mingw-w64-termcap/0001-tparam-replace-write-with-fprintf.patch";
>        hash = "sha256-R9XaLfa8fzQBt+M+uA1AFTvKYCeOWLUD/7GViazXwto=";
>      })
> +    ./0001-Fix-too-many-arguments-to-function-with-GCC15-C23.patch

`CFLAGS="$CFLAGS -std=gnu89` looks to me as better solution.

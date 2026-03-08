From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Sun, 08 Mar 2026 11:47:07 +0000
Message-ID: <497402.rc2901726178@nixpkgs.nixlore.dev>
In-Reply-To: <497402.rc2900946368@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev> <497402.rc2900946368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#discussion_r2901726178
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.gitattributes b/.gitattributes
> @@ -43,3 +43,6 @@ ci/OWNERS linguist-language=CODEOWNERS
>  # patching CRLF line endings from an upstream source package.
>  *.diff !text !eol
>  *.patch !text !eol
> +
> +# Torrent files are binary files and should not be re-encoded.
> +*.torrent !text !eol

I spotted Git seemed to be detecting the new .torrent file as text, but it didn't occur to me to _do_ anything about it. Thank you for catching this!

FWIW, I think the normal test for "is this a binary file" is "does this file contain any null bytes". The Sintel one does, but the new one doesn't. Which is essentially a specific aspect of the larger garbage-to-text ratio.

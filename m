From: "codevogel" <codevogel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vhs: recording failed (ttyd: navigation failed)
Date: Wed, 17 Jun 2026 21:54:27 +0000
Message-ID: <532638.c4735876907@nixpkgs.nixlore.dev>
In-Reply-To: <532638@nixpkgs.nixlore.dev>
References: <532638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532638#issuecomment-4735876907
X-GitHub-Login: codevogel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> More investigation is needed to find the commit, which broke `nixpkgs` + `vhs` between 2026-06-06 - 2026-06-16.

That seems a bit odd to me. Bear with me here, as I've been only using nix for a year, but the last commit on the vhs package specifically was the linked commit made 3 months ago.
And `ttyd` hasn't been altered for 5 months (see https://github.com/NixOS/nixpkgs/tree/567a49d1913ce81ac6e9582e3553dd90a955875f/pkgs/by-name/tt/ttyd ).

A clue might be this error about the `libuv` library not loading; 

```console
[codevogel@home-nest:~/demo/cwd]$ ttyd -p 7681 bash 
[2026/06/17 13:10:13:4107] N: ttyd 1.7.7 (libwebsockets 4.4.5-no_hash) 
[2026/06/17 13:10:13:4108] N: tty configuration: 
[2026/06/17 13:10:13:4108] N: start command: bash 
[2026/06/17 13:10:13:4108] N: close signal: SIGHUP (1) 
[2026/06/17 13:10:13:4108] N: terminal type: xterm-256color 
[2026/06/17 13:10:13:4108] N: The --writable option is not set, will start in readonly mode 
[2026/06/17 13:10:13:4108] E: lws_create_context: failed to load evlib_uv 
[2026/06/17 13:10:13:4108] E: libwebsockets context creation failed
```

I do see a commit made this month in `libuv` but that seems to just add a maintainer to the list and change nothing else: https://github.com/NixOS/nixpkgs/commits/nixos-unstable/pkgs/by-name/li/libuv/package.nix

So I'm not sure where to look.

@thoughtpolice (maintainer of ttyd) and @MiniHarinn (maintainer of libuv) would you mind taking a look and seeing if you have any pointers on what might be the issue here? Pleaee forgive me for the pings if you don't have anything to add to the topic.

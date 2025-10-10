From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spotify (Darwin)
Date: Fri, 10 Oct 2025 21:06:36 +0000
Message-ID: <450516.c3392309374@nixpkgs.nixlore.dev>
In-Reply-To: <450516@nixpkgs.nixlore.dev>
References: <450516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450516#issuecomment-3392309374
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It changed versions using an -exact- timestamp?

After some investigation, it appears the last commit before the one with the warning was for these timestamps:
`2025-09-12-00:37:56`
`2025-09-12-00:36:14` (this is an exact link for Spotify.dmg)
However if you go here:
https://web.archive.org/web/20250000000000*/https://download.scdn.co/SpotifyARM64.dmg
You will see there are no timestamps for september 12, closest one is september 10.

For that link to be reliable you have to create a snapshot, check it was succesfully created and copy the EXACT timestamp.

For example:

https://github.com/user-attachments/assets/5dcd359f-9ca1-49dd-afe0-da05c6d5b31b

So this is an example of exact link:
https://web.archive.org/web/20250910061349/https://download.scdn.co/SpotifyARM64.dmg
`2025-09-10-06:13:49`

TLDR: Last commit used non-exact timestamp, a new snapshot was created soon after it and now the link is serving that new snapshot.

(It is also possible a timestamp used to exist and was deleted (not sure if that is a thing), so I asked the ones in that commit to see if that happened)

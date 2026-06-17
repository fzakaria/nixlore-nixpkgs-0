From: "martinm07" <martinm07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spotify: always starts in xwayland (regression from 25.11)
Date: Wed, 17 Jun 2026 09:17:46 +0000
Message-ID: <531950.c4728053135@nixpkgs.nixlore.dev>
In-Reply-To: <531950@nixpkgs.nixlore.dev>
References: <531950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531950#issuecomment-4728053135
X-GitHub-Login: martinm07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see.
From what I understand, Spotify doesn't use Electron, though does use CEF. And from [here](https://www.spotify.com/us/opensource/), I can see that in `25.11`, the Spotify version packaged (`1.2.74.477.g3be53afe`) used Chromium version `139.0.7258.139`, and in `26.05`, the Spotify version packaged (`1.2.86.502.g8cd7fb22`) uses Chromium version 	`144.0.7559.97`.

And it looks like there was a change in Chromium version 140 where it "[began supporting Wayland by default](https://wiki.archlinux.org/title/Chromium#Native_Wayland_support)".

And in the [ArchWiki page for Spotify](https://wiki.archlinux.org/title/Spotify#Running_under_Wayland), I have actually found the fix. Apparently, the Wayland auto-detection is bugged if the `DISPLAY` env variable is set. `DISPLAY="" spotify` works.

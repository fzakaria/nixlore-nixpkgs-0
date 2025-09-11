From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify/darwin: add warning to check timestamp
Date: Thu, 11 Sep 2025 16:00:43 +0000
Message-ID: <442057.c3281604695@nixpkgs.nixlore.dev>
In-Reply-To: <442057@nixpkgs.nixlore.dev>
References: <442057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442057#issuecomment-3281604695
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, that is it. I did the following test:

- Aug 26 version, from current package: 
- `https://web.archive.org/web/20250826093914/https://download.scdn.co/SpotifyARM64.dmg`

- Aug 29 version, which seems to be fetched by Aug 26 URL: 
- `https://web.archive.org/web/20250829211423/https://download.scdn.co/SpotifyARM64.dmg`

Both return the same `sha256-fTyACxbyIgg7EwIgnNvNerJGUwAVLP2bg0TMnOegWeQ=` hash.

I'm not sure what the best long-term solution is. Merging this fix will work for now, unless this is a very rare occurrence.

Edit:
Okay, I found the `sha256-bs+rSMfIFG0FyHGDUtuk6tSbd5l6r6qUNH20hQQjZC0=` hash version. It is the Aug 19 version: `https://web.archive.org/web/20250819221151/https://download.scdn.co/SpotifyARM64.dmg`

TLDR: So I guess the one submitting the package version bump used the current day URL for both versions, but ARM64 was not crawled at the time. URL was serving Aug 19 version through that day URL and 3 days later it started distributing the newer version using the same URL.

Pain.

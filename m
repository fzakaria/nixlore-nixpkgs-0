From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenAsar: Does not play GIFs or videos
Date: Fri, 13 Nov 2026 18:45:02 +0000
Message-ID: <507233.c6861894174@nixpkgs.nixlore.dev>
In-Reply-To: <507233@nixpkgs.nixlore.dev>
References: <507233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507233#issuecomment-6861894174
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, so from testing @4evy's comment (and the most recent PR which contains half of it), there are apparently two main modes this can break in (and I think I've seen both with natural nixos-unstable updates in the last couple of months):

a) video does not play at all, clicking play just hangs on the first frame (but no detriment to any other part of discord)
b) starting playback of a video "crashes" discord (immediately recovered, app doesn't actually close, just hangs for a sec) but then playback continues normally. whether it happens after stopping and resuming the video depends on some kind of caching (message still loaded -> fine, unloaded in between -> "crashes" again)

I _think_ those same symptoms also apply to gif autoplay, but because of the way discord handles gifs that's a bit less trivial to reliably test/reproduce

| x | `EnableDrDc` left in | `EnableDrDc` patched out |
| - | - | - |
| libopenh264 left alone | a) | a) |
| libopenh264 updated | b) | at last, all normal 🥳 |

tested at nixpkgs `f4a03c008967841f2a0b3cb7c436fc6fc31671f6` (a week ish old nixos-unstable) and discord `withOpenASAR = true; withVencord = true;`

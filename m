From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenAsar: Does not play GIFs or videos
Date: Sat, 14 Nov 2026 01:18:55 +0000
Message-ID: <507233.c6869232878@nixpkgs.nixlore.dev>
In-Reply-To: <507233@nixpkgs.nixlore.dev>
References: <507233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507233#issuecomment-6869232878
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jemand771 tested it in a VM, each case was run with a clean disk:

a) video does not play at all, clicking play just hangs on the first frame (but no detriment to any other part of discord)
~~b) starting playback of a video "crashes" discord (immediately recovered, app doesn't actually close, just hangs for a sec) but then playback continues normally. whether it happens after stopping and resuming the video depends on some kind of caching (message still loaded -> fine, unloaded in between -> "crashes" again)~~
c) discord and the openasar window is completely white and unusable

| x | `EnableDrDc` left in | `EnableDrDc` patched out |
| - | - | - |
| libopenh264 left alone | c) | a) |
| libopenh264 updated | c) | works |

The white screen probably has to do something with the VM not having GPU passthrough and using software rendering.
At least I can also confirm that both modifications are necessary :)

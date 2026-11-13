From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenAsar: Does not play GIFs or videos
Date: Fri, 13 Nov 2026 20:27:21 +0000
Message-ID: <507233.c6864034733@nixpkgs.nixlore.dev>
In-Reply-To: <507233@nixpkgs.nixlore.dev>
References: <507233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507233#issuecomment-6864034733
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only experienced exactly your a) case, never (or at least not in the last 6 months) your b) case. Also even the libopenh264 patch alone fixes this, so my table:

| x | `EnableDrDc` left in | `EnableDrDc` patched out |
| - | - | - |
| libopenh264 left alone | a) | works |
| libopenh264 updated | works | works |

I have the same, newer libopenh264.so file:

```
.rw-------  1.7M gep  28 Oct 21:59   /home/gep/.config/discord/discord_asset_cache/openh264/libopenh264-2.7.0-linux64.8.so
```

If I delete `~/.config/discord/discord_asset_cache`, the file comes back with the same name and I observe the same behaviours.

I tested these with `nix run -f . openasar.tests.discord` on my PR, and also applied that PR as a patch on top of my system with `discord.override { withOpenASAR = true; withVencord = true; }`.
I didn't set up a clean environment like clearing discord cache files, or all discord files between runs, I may try again later with a clean VM on every run.

Not sure if it matters, but I only tested it on X11 with integrated AMD GPU.

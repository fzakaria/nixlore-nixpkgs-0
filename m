From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: default `useEmbeddedBitmaps` to `true` on 26.05
Date: Sun, 26 Apr 2026 14:38:42 +0000
Message-ID: <454989.c4322265793@nixpkgs.nixlore.dev>
In-Reply-To: <454989@nixpkgs.nixlore.dev>
References: <454989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454989#issuecomment-4322265793
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hides the real symptom of Firefox failing to use vector-based emoji fonts & forces (perhaps not just Firefox but all?) applications to use the Bitmap variants of emojis. This makes using emojis (for all applications?) blurry/pixelated at large font sizes, e.g. 256px or larger, which could impact graphic designers (Krita/GIMP/... users) that want to use large emojis for their graphics.

From what I've gathered, it is caused by KDE generating a fontconfig at `~/.config/fontconfig/fonts.conf` that seems to force Firefox to use anti-aliasing for all fonts, which it might not be able to for emoji fonts & thus doesnt render emojis. See #504527. Other DEs may also generate similar fontconfigs, though I haven't tested other DEs myself.

Instead of flipping `useEmbeddedBitmaps` to true (& thus hiding the symptoms of Firefox's emoji rendering), I believe it would be more ideal to identify & fix the root cause of Firefox's emoji rendering issues.

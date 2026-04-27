From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lets use the new `installFonts` hook
Date: Mon, 27 Apr 2026 01:37:34 +0000
Message-ID: <495640.c4323644890@nixpkgs.nixlore.dev>
In-Reply-To: <495640@nixpkgs.nixlore.dev>
References: <495640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495640#issuecomment-4323644890
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any advice for how to use `installFonts` with `terminus_fonts_ttf`? it includes version strings in the font file names, which we strip right now. Is there a way to do this with `installFonts`?

One way would be to simply mv (as in rename) the files in `preInstall`:

```nix
  preInstall = ''
    for i in *.ttf; do
      local destname="$(echo "$i" | sed -E 's|-[[:digit:].]+\.ttf$|.ttf|')"
      mv "$i" "$destname"
    done
  ''
```

and then let the hook put them in place for you

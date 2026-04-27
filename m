From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Mon, 27 Apr 2026 18:48:14 +0000
Message-ID: <513348.c4329607243@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4329607243
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@thiagokokada](https://github.com/thiagokokada) are you comfortable with including the following patch in you nixpkgs groff build? [fix-grotty-performance-regression.patch](https://github.com/user-attachments/files/27136537/fix-grotty-performance-regression.patch)
> 
> With it processing the `configuration.nix.5` manpage with groff 1.24.1 to 4.19 seconds compared to 3.49 seconds using groff 1.23.0, which seems to be an improvement from the current state.
> 
> If the patch works for you I'm happy to create the appropriate PR.

This is better, but still slower than groff 1.23.0:

```
$ time ./result/bin/man -P cat /run/current-system/sw/share/man/man5/configuration.nix.5.gz >/dev/null
./result/bin/man -P cat  > /dev/null  2.82s user 0.26s system 154% cpu 1.991 total
```

Also, running it interactively still takes a few seconds to render instead of being instantaneous like in groff 1.23.0.

I think that is the main issue BTW, this [comment](https://savannah.gnu.org/bugs/?68145#comment24) cites a paginated mode that was the default in groff 1.23.0 but seems to have changed in groff 1.24.x. I think the actual fix here is to force groff to go back to the paginated output from 1.23.0 version.

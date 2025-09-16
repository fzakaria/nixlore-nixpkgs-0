From: "midnightveil" <midnightveil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: non-nixos systems without locale-archive installed give perl warnings
Date: Tue, 16 Sep 2025 06:21:45 +0000
Message-ID: <443346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443346
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fedora, I'm also seeing this behaviour (as reported in #347965, just making an issue to track it as active). If I install `glibc-all-langpacks` (which provides locale-archive), it goes away.

```
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
        LANGUAGE = (unset),
        LC_ALL = (unset),
        LC_CTYPE = (unset),
        LC_NUMERIC = (unset),
        LC_COLLATE = (unset),
        LC_TIME = (unset),
        LC_MESSAGES = (unset),
        LC_MONETARY = (unset),
        LC_ADDRESS = (unset),
        LC_IDENTIFICATION = (unset),
        LC_MEASUREMENT = (unset),
        LC_PAPER = (unset),
        LC_TELEPHONE = (unset),
        LC_NAME = (unset),
        LANG = "en_AU.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").
```

> I know at least Red Hat based systems do not install `locale-archive` by default, but you can install it if you want. If you install it, it is in `/usr/lib/locale/locale-archive` and would work well with this patch. The problem is that not everyone has it installed, so Nix packages will still fail to use locales on the system.
> 
> A few things I've thought of:
 >  * One can set `LOCPATH` to support `/usr/lib/locale` *and* `$out/lib/locale`. This doesn't work with setuid binaries, however. Those require wrappers anyway and we might be able to fix it in the wrapper.
>  * One can set `COMPLOCALEDIR` (`make` flag `complocaledir=/usr/lib/locale`) at build time to modify *only* the location where locales are found. This, however, gets rid of *any* fallback in `$out`, so if this path is missing, you lose all locale support. This would probably break Nix builds unless `/usr/lib/locale` was mounted or a setup-hook configured `LOCALE_ARCHIVE` for every build.
>  
> Speaking of this, `LOCPATH` is only respected for non-setuid binaries. Is this behavior being respected for our patched-in `LOCALE_ARCHIVE` env variable too?
> 
> _Originally posted by @de11n in https://github.com/NixOS/nixpkgs/issues/347965#issuecomment-2818705983_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443346

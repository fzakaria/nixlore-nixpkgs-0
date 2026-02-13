From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make the default ld interpreter path work like /usr/bin/env already does
Date: Fri, 13 Feb 2026 10:55:04 +0000
Message-ID: <490000.c3896538369@nixpkgs.nixlore.dev>
In-Reply-To: <490000@nixpkgs.nixlore.dev>
References: <490000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490000#issuecomment-3896538369
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ELF files are not meaningfully different

It's not that simple.

`/bin/sh` is "just" a POSIX shell for running shell scripts. Nowadays, Ubuntu and Debian shipping DASH as `/bin/sh` has shaken out a lot of the compatibility problems. Many invocations are even simpler, if regrettable - just `/bin/sh -c {command}` as part of calling `system()`. Different `/bin/sh` are mostly interchangable. Meanwhile `/usr/bin/env` has a much simpler behavior, or two if you count `-S`. Different `/usr/bin/env` are almost entirely interchangable.

`/lib/ld-linux-x86-64.so.2` is a different story altogether. From its name or role you'd think it's just a loader, but it provides the fabric of dynamic linking, and is hopelessly tied to a single glibc version. This makes the situation materially different.

And the only way to build a more compatible dynamic program linking to glibc is to build it against a lower glibc version, which, granted, I'm sure you're aware, and Zig does provide, but it requires explicit action on the part of the user. Otherwise, in the rather common case of someone running stable NixOS using an unstable `nix-shell`/`nix develop`, if the Zig version has updated in on unstable, and Zig's default glibc version has change, it would just break. This is hardly "just" making the default dynamic linker path exist.

(Full disclosure: I made an attempt at https://github.com/NixOS/nixpkgs/pull/438621 earlier. It seems that Zig and Nixpkgs have incompatible ideas on how cross compilation works, effectively causing them to "cancel out" and actually break cross. Having literally never written a single line of Zig before, I'd appreciate some guidance on how to deal with these things.)

Going back to `env` for a bit, scripts call `env` to enable them to select the real interpreter based on an environment variable `$PATH`. Similarly, `nix-ld` allows programs linking to the LSB dynamic linker path to select a real interpreter/loader from the environment variable `$NIX_LD`, among other things.

> If it offers benefit and solves a problem, then why is nix-ld third party?

I don't understand why this is specifically a problem. There are so many parties making software that culminate in a full NixOS system, so why is nix-ld being "third" party suddenly a problem? What would make nix-ld not third party?

If you mean why it isn't enabled by default... It isn't needed by default. Nixpkgs provide programs that do not depend on a "system default" glibc and do not need nix-ld.

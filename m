From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.kernels.*: `.override { version = ...; }` does not work
Date: Mon, 04 May 2026 17:08:18 +0000
Message-ID: <516301.c4372938569@nixpkgs.nixlore.dev>
In-Reply-To: <516301@nixpkgs.nixlore.dev>
References: <516301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516301#issuecomment-4372938569
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's documented on the wiki (that's where I eventually found how to do it), but there's no documentation in nixpkgs itself, and not even reading the source makes it obvious. In fact, everything looked like `version` should be directly override-able.

https://github.com/NixOS/nixpkgs/blob/d899006c29e958476f23ce45e0043e1bf92102e7/pkgs/os-specific/linux/kernel/build.nix#L48-L51

https://github.com/NixOS/nixpkgs/blob/d899006c29e958476f23ce45e0043e1bf92102e7/pkgs/os-specific/linux/kernel/generic.nix#L23-L31

Especially since specifying it in the first place *doesn't* need `argsOverride`:

https://github.com/NixOS/nixpkgs/blob/d23b42274c34f233ddfb543062b2d78028ab2907/doc/packages/linux.section.md?plain=1#L63-L66

AFAIK this is the *only* class of packages that breaks this pattern. This ought to be documented far better.

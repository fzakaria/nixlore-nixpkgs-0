From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frama-c: 31.0 -> 32.1
Date: Thu, 23 Apr 2026 22:18:42 +0000
Message-ID: <512924.c4308658580@nixpkgs.nixlore.dev>
In-Reply-To: <512924@nixpkgs.nixlore.dev>
References: <512924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512924#issuecomment-4308658580
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Concerning the rename (framac -> frama-c): the program's official name is Frama-C, and [the package is called frama-c in all distributions](https://repology.org/project/frama-c/versions) except in nixpkgs (I didn't find the package at first because of this). I think it makes sense to rename it.

I cleaned up the dependencies and made some optional. I removed setupHook (what was the purpose?)
frama-c and frama-c-gui seem to work, but I only tested with the WP plugin.

Ivette is the new (since Frama-C 25) Electron GUI, replacing the GTK one (which is being removed in the next version). It is packaged inside Frama-C's repository a bit strangely: at build time, the ivette directory is archived. At first launch, the directory is decompressed and Ivette is built. I figured it is to avoid making the opam version depend on NodeJS and Electron.
As I think this behavior is against nix principles (and I have no idea if it actually works in NixOS), I moved Ivette to another package to actually build it at built-time.
For now, Ivette launches, but I haven't tested it further. I'm not confident on some points though:
- Should Ivette be in its own package, or should it be part of the frama-c package?
- If we decide to put Ivette in its own package, do we have to make sure that it is synchronized with the Frama-C package?

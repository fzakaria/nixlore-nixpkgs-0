From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sat, 27 Sep 2025 20:42:06 +0000
Message-ID: <431820.c3342033630@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3342033630
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@greg-hellings](https://github.com/greg-hellings)
> 
> > I think I might not have written clearly here. I meant when I install cross platform apps on Windows I find it is not uncommon to find that they create C:\Program Files\MyApp{bin,lib,etc,share} just like they would expect to find on *NIX
> 
> Totally understandable. But if we use the same pattern would we not be showing favoritism to cross-platform apps? I think it could introduce issues for Windows first development. When in the context of an OS, I think it makes sense to treat them like a first class citizen. I think what you said has merit though, this can be seen as a predicate of how to handle this.

I don't think it gives preferential treatment. My point was just that the `C:\Program Files\` often serves a function similar to `/nix/store` in that it serves as a prefix for an application. Just like you might find under `/nix/store/*-myapp-1.2.3/` a set of directories like `bin/`, `lib/`, and so forth, it is also not uncommon to find those same directories under `C:\Program Files\myapp`. I know the applications I build install in that way.

So having `/nix/store/*-xiphos/bin/xiphos` on Linux, when I build for the Windows target I would expect to find the build product at `/nix/store/*-xiphos/bin/xiphos.exe`. Then I can just zip up the entirety of the prefix, drop it into my Windows box at `C:\Program Files\Xiphos` and it functions as expected, with the binary at `C:\Program Files\Xiphos\bin\xiphos.exe`. If the Nix store added a `/nix/store/*-xiphos/Program Files/xiphos/` to the paths, it would be odd. It also wouldn't present any difficulties, either, as I would just pull files from that deeper prefix.

Ultimately, it wouldn't solve the question of whether the GTK dll files that Xiphos depends on should be installed to `lib/` or `bin/`, though. The app would still expect to find its resources under `bin/`, `lib/`, `etc/` and `share/` directories under whichever prefix it finds itself living in, and by adding more to the Nix store path prefix all you've done is push the question deeper into the filesystem.

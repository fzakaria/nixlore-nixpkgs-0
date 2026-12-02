From: "bnuuydev" <bnuuydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openscad-unstable
Date: Wed, 02 Dec 2026 07:04:24 +0000
Message-ID: <596414.c7337740917@nixpkgs.nixlore.dev>
In-Reply-To: <596414@nixpkgs.nixlore.dev>
References: <596414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596414#issuecomment-7337740917
X-GitHub-Login: bnuuydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran `git bisect` to determine the bad commit:

```
# bad: [3a10039afd81e3d429434ea4a8e7a4a4f72eddcd] openscad-unstable: remove duplicate stdenv
# good: [459f7ba32dda54d47347ec00e32787f374d94848] devcontainer: prune deps before install (#578159)
git bisect start '3a10039afd81e3d429434ea4a8e7a4a4f72eddcd' '459f7ba32dda54d47347ec00e32787f374d94848'
# good: [deee1f8a064d9a5ec02bef689a0ae8687a747fe3] openscad-unstable: enable strictDeps, __structuredAttrs
git bisect good deee1f8a064d9a5ec02bef689a0ae8687a747fe3
# bad: [8075c1d1b20b34ee25bdd44ea66ccedca82a1c06] openscad-unstable: use qt6
git bisect bad 8075c1d1b20b34ee25bdd44ea66ccedca82a1c06
# good: [4d6d71745a71392498a28bad29f2e9a6d3b42ab1] openscad-unstable: use cmake functions
git bisect good 4d6d71745a71392498a28bad29f2e9a6d3b42ab1
# first 'bad' commit: [8075c1d1b20b34ee25bdd44ea66ccedca82a1c06] openscad-unstable: use qt6
```

So seems that 8075c1d1b20b34ee25bdd44ea66ccedca82a1c06 (migrating from qt5 to qt6 for non-darwin) is the problem? I doubly verified this by reverting 8075c1d1b20b34ee25bdd44ea66ccedca82a1c06 in my local repo, which fixed the issue whilst retaining the new version of openscad-unstable and the other changes to the package itself.

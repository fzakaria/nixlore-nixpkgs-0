From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-ge-bin: package is not self-contained, breaking non-Steam usage
Date: Sun, 28 Jun 2026 20:41:54 +0000
Message-ID: <536380.c4827334805@nixpkgs.nixlore.dev>
In-Reply-To: <536380@nixpkgs.nixlore.dev>
References: <536380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536380#issuecomment-4827334805
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please be aware, that the package provides the compattool on a different output, so that people can not accidentally add it to `environement.systemPackages`. That avoids that the snippet from 1. is actually building.

The eval error should looks like this:

```
pkgs.buildEnv error: The store path /nix/store/w7fpm38d89kkm8i8da3rjbzx9029mbmv-proton-ge-bin-GE-Proton10-34 is a file and can't be merged into an environment using pkgs.buildEnv! at /nix/store/pai2wycnlspqn7x9a7kc45rp3kbf0mr0-builder.pl line 140.
```

That is not very useful tho as error, but should IMHO direct people that they are actually doing something unintended.

Aside that, the approach by @Gliczy should archive the declarative solution that you are looking for according your initial post.

And as extra hint, the solution 3 you are providing is not correct, `programs.steam` is not a home-manager module, that is from nixos.

What me wonders, where did you get the expected behavior description from? As we are here just repackaging the proton-ge package from github, i am confused that you are claiming that proton distrubutions are expecting a `dist` on top level, or is that just AI hallucination? 


About the find command, if executed like this `find -L /nix/store/*-proton-ge-bin-*/ -name "wine64"` you will acutally find the wine64 binary in `files/bin` (where its placed by upstream). That is due to the fact that find is not following links and we just link `$src` to `$steamcompattool`.

From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Wed, 14 Oct 2026 21:16:59 +0000
Message-ID: <512785.c6178693618@nixpkgs.nixlore.dev>
In-Reply-To: <512785@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#issuecomment-6178693618
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though I'm not sure how do deal with the fact that this package won't build when dbPath is not present.

Yeah, that's exactly what I meant two messages earlier, but I also didn't have a solution to the `dbPath` problem then. But I gave this some more thought today and I think I have an idea on how to approach this. :)

> Though I'm not sure how do deal with the fact that this package won't build when dbPath is not present.

I realized this might actually not be that big of a problem. For example, packages that require a manual download of a file using [`requireFile`](https://nixos.org/manual/nixpkgs/unstable/#requirefile) fail to build unless that specific file is present in the store. And Hydra can be stopped from building a package by setting `meta.hydraPlatforms = [ ];`.

Maybe we could take a similar approach: Move the package to `pkgs/by-name`, make it take an argument like `dbPath ? (path + "/programs.sqlite")`, then add a `preBuild` to the package definition (that's supported by `replaceVars`) that fails with a useful error message if that path doesn't exist. The `path + "/programs.sqlite"` default is that same as that of the `dbPath` NixOS option and I think it might also be a good choice here because nixpkgs tarballs from https://channels.nixos.org include that database, at least according to the `dbPath` option description, so the build wouldn't fail in that case.

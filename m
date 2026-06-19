From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `meta.problems` cause eval CI to fail!
Date: Fri, 19 Jun 2026 13:42:25 +0000
Message-ID: <523712.c4752079790@nixpkgs.nixlore.dev>
In-Reply-To: <523712@nixpkgs.nixlore.dev>
References: <523712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523712#issuecomment-4752079790
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we have a different use case of how to use `meta.problems`.

I think of it more of an interface to unifie the user facing errors and warnings, like broken, unfree, unsupported, and so on, and I don't think those should lead to CI failing, and from what I currently see implemented seems to align with though about this interface.

> As I mentioned in my comment, this also means you will never catch usage of `meta.problem`atic packages in Nixpkgs itself.

Why would that not work?

From what I can see we could have the errors we want to fail in CI just be added `problems.matchers = lib.mkForce [ ];` in `nixpkgs/ci/eval/outpaths.nix`, where the ones we want for users could be added in `pkgs/top-level/config.nix`. I don't think that they need to have exactly the same handler.

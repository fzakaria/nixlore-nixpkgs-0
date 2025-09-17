From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rubyPackages: update, pin rails
Date: Wed, 17 Sep 2025 20:53:44 +0000
Message-ID: <443679.c3304532893@nixpkgs.nixlore.dev>
In-Reply-To: <443679@nixpkgs.nixlore.dev>
References: <443679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443679#issuecomment-3304532893
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think we're going to have to split the main file into one per top-level package if we want this to work. Right now it seems like we're never going to get a reasonable set of packages because of all the interdependencies.
> 
> not sure what you mean, buy if `a` is listed in Gemfile, and `a` depends on `b`, we expect `rubyPackages.a` and `rubyPackage.b` to be present, this is what we have today

Even if `b` is _not_ in Gemfile? I would only expect the packages explicitly listed in Gemfile to be in the top level of the finished package set, and any other packages to be in, e.g., rubyPackages.a.buildDeps`. That way we'll be able to upgrade any package without worrying about other Ruby packages which may be irrelevant in the usage context.

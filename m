From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chickenPackages.chickenEggs: update
Date: Thu, 04 Sep 2025 15:11:52 +0000
Message-ID: <439007.c3254180161@nixpkgs.nixlore.dev>
In-Reply-To: <439007@nixpkgs.nixlore.dev>
References: <439007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439007#issuecomment-3254180161
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think these kind of Eval failures only appear when allowing to evaluate broken packages. Aka, I get it when I do this:

```
NIXPKGS_ALLOW_BROKEN=1 nix-build -A chickenPackages.chickenEggs.glut --argstr system aarch64-darwin
```

We can't eval broken packages. Not sure whether it was possible in the past. In any case, `nixpkgs-review` tries to do that on local eval (?).

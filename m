From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cxxmatrix: init at 0-unstable-2024-06-17
Date: Thu, 17 Jul 2025 09:39:23 +0000
Message-ID: <425836.c3083367514@nixpkgs.nixlore.dev>
In-Reply-To: <425836@nixpkgs.nixlore.dev>
References: <425836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425836#issuecomment-3083367514
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to check if this actually builds after our changes, it currently fails on `installPhase` because of this:

https://github.com/akinomyoga/cxxmatrix/blob/master/GNUmakefile#L29-L47

We're probably missing this:

```nix
makeFlags = [ "PREFIX=${placeholder "out"}" ];
```

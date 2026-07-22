From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] shadcn: 3.7.0 -> 4.11.0
Date: Wed, 22 Jul 2026 22:42:49 +0000
Message-ID: <540893.c5052360843@nixpkgs.nixlore.dev>
In-Reply-To: <540893@nixpkgs.nixlore.dev>
References: <540893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540893#issuecomment-5052360843
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, there do seem to be some nontrivial changes to the CLI interface. The simplest use cases, like initializing shadcn in a project or adding components without any args, seem to be fine, but some flags were removed and outputs changed. So maybe shouldn't be backported

Okay, let's not backport it then.

> Is the goal to backport packages changed in https://github.com/NixOS/nixpkgs/issues/529285 and then remove pnpm 9 from stable?

Mostly yes, the goal is to keep stable packages usable by default, currently people who depend on `shadcn` will get an eval error about the unsecure package.
`pnpm_9` will not be removed from 26.05, if we remove it in unstable, it will be only removed from the next NixOS release (hopefully in 26.11).

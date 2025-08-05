From: "miampf" <miampf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun-krun: init at 1.22
Date: Tue, 05 Aug 2025 08:48:41 +0000
Message-ID: <427259.c3154152567@nixpkgs.nixlore.dev>
In-Reply-To: <427259@nixpkgs.nixlore.dev>
References: <427259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427259#issuecomment-3154152567
X-GitHub-Login: miampf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I decided to put this in an extra package to not interfer with the existing `crun` package, even tho `crun` is also an output binary (due to `krun` being a symlink to `crun` linked with appropriate libraries).
> > If this should instead be an option enabled by a variable flag in crun, I can change it accordingly :)
> 
> Can you give an example of what would interfere there?
> 
> From a reviewer perspective this seems at first sight unnecessary as we duplicate quite some code and need to update both, so we would want to put it in the crun package. Also do we even need a flag for it?

The only thing that could interfere is the linking to the additional libraries. This _should_ not be a problem since — according to the documentation of `crun` — only the `krun` symlink would trigger different behavior. However, I am not too familiar with the `crun` codebase so I am not 100% sure if running the `krun` symlink is the only way to trigger other behavior, which is why I decided to write `crun-krun` as a different package. I am completely fine with closing this PR at the discretion of a `crun` maintainer to open a new one that integrates `krun` into the existing package. A flag would probably be unnecessary then, but could be included to ensure that existing `crun` users aren't running into unexpected behavior.

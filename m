From: "nmeum" <nmeum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] guile-git: 0.9.0 -> 0.10.0
Date: Wed, 10 Sep 2025 11:55:50 +0000
Message-ID: <441744.c3274622065@nixpkgs.nixlore.dev>
In-Reply-To: <441744@nixpkgs.nixlore.dev>
References: <441744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441744#issuecomment-3274622065
X-GitHub-Login: nmeum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that Guix does not fail build without this upgrade as the Guix version in stable does not include [this upstream commit](https://codeberg.org/guix/guix/commit/ad6dfd941b36ce7a8ecf41705c855fe44eddd3b3) and invocation of an undefined procedure (`graph-descendant?` [added in guile-git 0.10.0](https://gitlab.com/guile-git/guile-git/-/blob/f9eeff4f6d316b481bdc3cc74dc95cd36917b536/NEWS#L44) and required by Guix) is a runtime-error in Guile.

It does print a warning though if we look at the most recent [Guix stable build](https://hydra.nixos.org/build/305315159/nixlog/1) on Hydra:

```
[ 14%] GUILEC   guix/git.go
guix/git.scm:767:12: warning: possibly unbound variable `graph-descendant?'
```

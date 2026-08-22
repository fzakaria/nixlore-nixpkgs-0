From: "ravi-arnan" <ravi-arnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minikube: installs $out/bin/kubectl symlink, breaking buildEnv when kubectl is also installed
Date: Sat, 22 Aug 2026 04:26:24 +0000
Message-ID: <551845.c5377861257@nixpkgs.nixlore.dev>
In-Reply-To: <551845@nixpkgs.nixlore.dev>
References: <551845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551845#issuecomment-5377861257
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can take this one.

Reproduced on NixOS 26.11, x86_64-linux:
```
$ nix-build -E 'with import <nixpkgs> {}; buildEnv { name = "t"; paths = [ kubectl minikube ]; }'
pkgs.buildEnv error: two given paths contain a conflicting subpath:
  `/nix/store/57cd4zz5r5fcp8ng0w0qd8x83rn2y05s-minikube-1.38.1/bin/kubectl' and
  `/nix/store/87yqi8l6g2387fjhsvrhwaxggvjychq0-kubectl-1.36.3/bin/kubectl'
```
One note on the proposed fix, since it changes what to write: a `withKubectl ? true` argument would
give people an escape hatch, but it leaves the collision in place for everyone who does not know to
override it, so the default install of `kubectl` plus `minikube` would still fail.

`buildEnv` already has a mechanism for exactly this. `builder.pl` resolves colliding paths by
`meta.priority` and only aborts when the two priorities are equal, so giving minikube a priority one
step below kubectl's makes the real `kubectl` win, keeps `minikube`'s own `$out/bin/kubectl` for
anyone who installs minikube alone, and needs no new argument. `inetutils` already does this against
`util-linux`. It is a `meta`-only change, so it does not rebuild minikube.

Testing that now; PR shortly.

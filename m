From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] immich: 2.7.5 -> 3.0.1
Date: Sat, 10 Oct 2026 07:48:24 +0000
Message-ID: <539560.c6095281102@nixpkgs.nixlore.dev>
In-Reply-To: <539560@nixpkgs.nixlore.dev>
References: <539560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539560#issuecomment-6095281102
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be acceptable to replace the insecure thing ( https://github.com/NixOS/nixpkgs/pull/559289 ) with a warning message on switch?
(hmm, now I'm checking I see no `warnings` in pkgs/, probably because downloading something from cache would not display these so they'd be useless, but replacing pkgs.immich with `lib.warn "immich 2.x is no longer updated & has security issues (CVE-x,y) consider upgrading" pkgs.immich_` should work even if it's a bit kludgy...)
(
EDIT: apparently looking at aliases.nix we could make immich/package.nix mkDerivation go like
```
lib.warnOnInstantiate "...message..." (
  stdenv.mkDerivation (finalAttrs: {
    ...
  })
)
```
)
 

Rationale:
I'm happy with not backporting anything (as said here it's not too difficult to pick a single package from nixos-unstable), but `knownVulnerabilities` is a fairly heavy hammer: as far as I understand, immich themselves recommend not exposing the immich UI on the internet and I suspect many here use it only on their local network and/or with immich-public-proxy in a family setting, so my reading of the CVEs is that the impact should be fairly minor for most people.

OTOH knownVulnerabilities is fairly annoying to bypass (mostly because it requires building ourselves), and speaking of my own usage of nixos I generally want to upgrade because of something specific and don't want to spend time messing with something like this immediately: I'm already running 2.x, so keeping immich as is and upgrading the rest of my system is a strict positive, why should I have to delay the rest of the system's upgrade?
If a warning is printed everytime the system is rebuilt I'll do my homework and upgrade the package later on my own time (... and this is what I did with NIXPKGS_ALLOW_INSECURE=1 anyway, just at the cost of a rebuild...)

Well, ultimately the rebuild wasn't so bad, so feel free to ignore me, I just felt that since I've lost 15 minutes checking what this all was about, I might as well waste more time writing this and annoy everyone subscribed here /grin

Thanks for all the work maintaining this!

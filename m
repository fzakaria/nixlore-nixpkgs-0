From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add build time syntax validation
Date: Sat, 04 Jul 2026 10:14:40 +0000
Message-ID: <474858.c4881584509@nixpkgs.nixlore.dev>
In-Reply-To: <474858@nixpkgs.nixlore.dev>
References: <474858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474858#issuecomment-4881584509
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried filing a PR against nginx for this?
> 
> I think having syntax-checks on build-time rather than deploy-time isn't uncommon. And I'm not a fan of having a downstream-patch for this tbh.

I haven't contacted upstream about it, but after a second thought this sounds like a better way, hopefully I'll have time for it in a few days :)

I was seeing this as a somewhat Nix specific problem: in my head most other distros don't have this translation layer for configurations that have a chance to catch issues like this, and they are not sandboxed and have access to networking and SSL certificates, so the already existing `-t`/`-T` flags work just as well.
So I thought this wouldn't help others outside of the Nix (and maybe Guix?) community and we should keep it downstream, but it's more like a feature patch (that's not that trivial) instead of a Nix-specific patch that e.g. removes hard coded build tool paths, and I haven't really seen many feature patches in nixpkgs so I agree with your point.

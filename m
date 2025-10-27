From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "splice.nix: make pkgs splicedPackages"
Date: Mon, 27 Oct 2025 19:52:20 +0000
Message-ID: <456138.c3453053086@nixpkgs.nixlore.dev>
In-Reply-To: <456138@nixpkgs.nixlore.dev>
References: <456138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456138#issuecomment-3453053086
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Dropping `stdenv/native` along the way, which was broken right now anyway - and causes infinite recursions through these `nativeTools` & co. arguments.
> 
> The changes here wouldn’t cause that without the `__splicedPackages` in `all-packages.nix`, right?

That's what I thought at first, but it doesn't seem to be the case, no, at least when I tried this morning. OTOH, I had received confusingly different results from time to time, so I'm not really trusting myself to always hold this correctly. I will test and confirm it again, but my current idea is that this is indeed already required for the actual reapply.

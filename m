From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icm: init at 0.10.49
Date: Sat, 16 May 2026 13:01:29 +0000
Message-ID: <519959.c4466923565@nixpkgs.nixlore.dev>
In-Reply-To: <519959@nixpkgs.nixlore.dev>
References: <519959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519959#issuecomment-4466923565
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > broken?
> > broken = stdenv.hostPlatform.isDarwin;
> 
> My point is that it is useless to init a package as broken on a platform. Might as well remove the platforms or at least do it cleanly and search the issue

If upstream supports darwin, then the `platforms` attribute is fine as is, and setting `broken = stdenv.hostPlatform.isDarwin;` is correct in this case. Either way, the package won’t evaluate, and Hydra won’t try to build it for Darwin.

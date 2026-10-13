From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Tue, 13 Oct 2026 09:58:22 +0000
Message-ID: <512785.c6143034880@nixpkgs.nixlore.dev>
In-Reply-To: <512785@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#issuecomment-6143034880
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree, but command-not-found is not a package, and I'm not sure where to move it to.

What I had in mind was passing it as an argument to the `replaceVarsWith` call in the NixOS module. That's basically our package definition here (extra arguments are passed through to `stdenvNoCC.mkDerivation`). That said, there isn't any precedent for doing this in a package that's defined in a NixOS module (because packages normally live in `pkgs`), so if there's any compelling argument against doing this that I'm missing, I'm happy to change my mind.
